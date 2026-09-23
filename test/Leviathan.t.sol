// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import {Test} from "forge-std/Test.sol";
import {Commons} from "../src/Commons.sol";
import {World} from "../src/World.sol";
import {Renderer} from "../src/Renderer.sol";
import {Citizen} from "../src/Citizen.sol";
import {Kyc} from "../src/leviathan/Kyc.sol";
import {Sanctions} from "../src/leviathan/Sanctions.sol";
import {Finalization} from "../src/leviathan/Finalization.sol";

interface ICitizen {
    function body() external view returns (bytes32[2] memory);
    function implementation() external view returns (address);
}

interface ICommonsView {
    function stars() external view returns (uint256[30] memory);
}

interface ILeviathanView {
    function glyphs() external view returns (bytes memory);
}

contract LeviathanTest is Test {
    uint256 constant SIZE = 12600;
    uint256 constant PER = 126;

    Commons commons;
    World wc;
    Renderer renderer;
    uint64 baseTime;
    uint64 constant INTERVAL = 60;
    uint96 constant BOUNTY = 0.01 ether;

    function setUp() public {
        vm.deal(address(this), 100 ether);
        commons = new Commons();
        wc = new World(address(commons), address(0x5011));
        renderer = new Renderer(address(wc));
        wc.setRenderer(address(renderer));

        string memory j = vm.readFile("art/constellations.json");
        World.Seed[] memory p = new World.Seed[](3);
        p[0] = _seed(j, 0, address(new Kyc()));
        p[1] = _seed(j, 1, address(new Sanctions()));
        p[2] = _seed(j, 2, address(new Finalization()));

        baseTime = uint64(block.timestamp + 100);
        wc.found{value: BOUNTY * 3}(p, baseTime, INTERVAL, BOUNTY);
    }

    function _seed(string memory j, uint256 i, address to) internal pure returns (World.Seed memory) {
        return World.Seed(
            to,
            [
                bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].lo"))),
                bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].hi")))
            ]
        );
    }

    function _pos(uint256 id, uint256 j) internal pure returns (uint256) {
        return mulmod(127, id * PER + j, SIZE);
    }

    function _proxy(uint256 id) internal view returns (address) {
        return wc.citizens(id);
    }

    function _body(uint256 id) internal view returns (bytes memory out) {
        bytes memory f = bytes(vm.readFile("art/leviathan.txt"));
        bytes memory art = new bytes(SIZE);
        uint256 k;
        for (uint256 i = 0; i < f.length; i++) {
            if (f[i] != 0x0a) art[k++] = f[i];
        }
        out = new bytes(PER);
        for (uint256 j = 0; j < PER; j++) {
            out[j] = art[_pos(id, j)];
        }
    }

    function test_Citizen_carriesBody() public view {
        bytes32[2] memory b = ICitizen(_proxy(0)).body();
        assertTrue(b[0] != bytes32(0) && b[1] != bytes32(0));
    }

    function test_Pre_starsAreThirtyUnique() public view {
        uint256[30] memory s = ICommonsView(_proxy(0)).stars();
        for (uint256 a = 0; a < 30; a++) {
            assertLt(s[a], SIZE);
            for (uint256 b = a + 1; b < 30; b++) {
                assertTrue(s[a] != s[b]);
            }
        }
    }

    function test_Execute_revealsBody_keepsBody() public {
        uint256 id = 0;
        address p = _proxy(id);
        bytes32[2] memory b0 = ICitizen(p).body();

        vm.warp(baseTime + INTERVAL * id + 1);
        Commons(payable(p)).execute();

        assertEq(keccak256(ILeviathanView(p).glyphs()), keccak256(_body(id)));
        bytes32[2] memory b1 = ICitizen(p).body();
        assertEq(b0[0], b1[0]);
        assertEq(b0[1], b1[1]);
        vm.expectRevert();
        Kyc(payable(p)).requireKyc();
    }

    function test_Execute_isTimeGated() public {
        uint256 id = 1;
        address p = _proxy(id);
        uint64 t = baseTime + INTERVAL * uint64(id);

        vm.warp(t - 1);
        vm.expectRevert();
        Commons(payable(p)).execute();
        assertEq(ICitizen(p).implementation(), address(commons));

        vm.warp(t);
        Commons(payable(p)).execute();
        assertTrue(ICitizen(p).implementation() != address(commons));
    }

    function test_States_and_Crown() public {
        vm.expectRevert();
        wc.crown();
        for (uint256 id = 0; id < 3; id++) {
            vm.warp(baseTime + INTERVAL * id + 1);
            Commons(payable(_proxy(id))).execute();
        }
        bool[] memory s = wc.states();
        for (uint256 i = 0; i < 3; i++) {
            assertTrue(s[i]);
        }
        wc.crown();
        assertEq(wc.ownerOf(0), address(0x5011));
    }

    receive() external payable {}
}
