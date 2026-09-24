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

contract LeviathanTest is Test {
    uint256 constant SIZE = 12600;

    Commons commons;
    World wc;
    Renderer renderer;
    uint64 baseTime;
    uint64 constant INTERVAL = 60;
    uint96 constant BOUNTY = 0.01 ether;

    function setUp() public {
        vm.deal(address(this), 100 ether);
        commons = new Commons();
        wc = new World();
        renderer = new Renderer(address(wc));
        wc.setRenderer(address(renderer));

        string memory j = vm.readFile("art/constellations.json");
        baseTime = uint64(block.timestamp + 100);
        address[] memory cs = new address[](3);
        cs[0] = _citizen(j, 0, address(new Kyc()));
        cs[1] = _citizen(j, 1, address(new Sanctions()));
        cs[2] = _citizen(j, 2, address(new Finalization()));
        wc.populate(cs);
    }

    function _citizen(string memory j, uint256 i, address to) internal returns (address) {
        bytes32 north = bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].lo")));
        bytes32 south = bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].hi")));
        uint64 t = baseTime + INTERVAL * uint64(i);
        bytes memory data = abi.encodeWithSignature("initialize()");
        return address(new Citizen{value: BOUNTY}(address(commons), data, north, south, uint16(i), t, to));
    }

    function _proxy(uint256 id) internal view returns (Citizen) {
        return Citizen(payable(wc.citizens(id)));
    }

    function test_Citizen_carriesBody() public view {
        Citizen c = _proxy(0);
        assertTrue(c.north() != bytes32(0) && c.south() != bytes32(0));
    }

    function test_Pre_starsAreThirtyUnique() public view {
        bytes memory sk = Commons(payable(wc.citizens(0))).sketch();
        uint256[30] memory s;
        for (uint256 m = 0; m < 30; m++) {
            s[m] = (uint256(uint8(sk[3 * m])) << 8) | uint8(sk[3 * m + 1]);
        }
        for (uint256 a = 0; a < 30; a++) {
            assertLt(s[a], SIZE);
            for (uint256 b = a + 1; b < 30; b++) {
                assertTrue(s[a] != s[b]);
            }
        }
    }

    function test_Execute_revealsBody_keepsBody() public {
        Citizen c = _proxy(0);
        bytes32 n = c.north();
        bytes32 s = c.south();

        vm.warp(baseTime + INTERVAL * 0 + 1);
        Commons(payable(address(c))).execute();

        assertTrue(c.executed());
        assertEq(c.north(), n);
        assertEq(c.south(), s);
        vm.expectRevert();
        Kyc(payable(address(c))).requireKyc();
    }

    function test_Execute_isTimeGated() public {
        Citizen c = _proxy(1);
        uint64 t = baseTime + INTERVAL * 1;

        vm.warp(t - 1);
        vm.expectRevert();
        Commons(payable(address(c))).execute();
        assertFalse(c.executed());

        vm.warp(t);
        Commons(payable(address(c))).execute();
        assertTrue(c.executed());
    }

    function test_MintedAtFounding_and_States() public {
        assertEq(wc.ownerOf(0), address(this));
        for (uint256 id = 0; id < 3; id++) {
            vm.warp(baseTime + INTERVAL * id + 1);
            Commons(payable(wc.citizens(id))).execute();
        }
        bool[] memory st = wc.states();
        for (uint256 i = 0; i < 3; i++) {
            assertTrue(st[i]);
        }
    }

    receive() external payable {}
}
