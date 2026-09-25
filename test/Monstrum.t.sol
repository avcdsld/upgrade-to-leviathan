// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import {Test} from "forge-std/Test.sol";
import {Commons} from "../src/Commons.sol";
import {World} from "../src/World.sol";
import {Renderer} from "../src/Renderer.sol";
import {Citizen} from "../src/Citizen.sol";
import {Kyc} from "../src/monstrum/Kyc.sol";
import {Sanctions} from "../src/monstrum/Sanctions.sol";
import {Finalization} from "../src/monstrum/Finalization.sol";

contract MonstrumTest is Test {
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
        bytes32[2] memory body = [
            bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].lo"))),
            bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].hi")))
        ];
        uint64 t = baseTime + INTERVAL * uint64(i);
        bytes memory data = abi.encodeWithSignature("initialize()");
        return address(new Citizen{value: BOUNTY}(address(commons), data, address(wc), body, uint16(i), t, to));
    }

    function _proxy(uint256 id) internal view returns (Citizen) {
        return Citizen(payable(wc.citizens(id)));
    }

    function test_Citizen_carriesBody() public view {
        Citizen c = _proxy(0);
        assertTrue(c.body(0) != bytes32(0) && c.body(1) != bytes32(0));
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
        bytes32 n = c.body(0);
        bytes32 s = c.body(1);

        vm.warp(baseTime + INTERVAL * 0 + 1);
        Commons(payable(address(c))).execute();

        assertTrue(c.executed());
        assertEq(c.body(0), n);
        assertEq(c.body(1), s);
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

    function test_MintedAtFounding() public {
        assertEq(wc.ownerOf(0), address(this));
        for (uint256 id = 0; id < 3; id++) {
            vm.warp(baseTime + INTERVAL * id + 1);
            Commons(payable(wc.citizens(id))).execute();
            assertTrue(_proxy(id).executed());
        }
    }

    // Phase one (the commons) is open to anyone; thereafter only the crown — token 0 — may re-dress.
    function test_Enclosure_thenSovereign() public {
        Citizen c = _proxy(0);
        vm.warp(baseTime + 1);
        vm.prank(address(0xBEEF));
        Commons(payable(address(c))).execute();
        assertTrue(c.executed());

        address a = address(new Finalization());
        address b = address(new Kyc());
        address d = address(new Kyc());

        vm.prank(address(0xBEEF));
        vm.expectRevert();
        Kyc(payable(address(c))).upgradeTo(a);

        Kyc(payable(address(c))).upgradeTo(a);
        assertEq(_impl(address(c)), a);

        wc.transferFrom(address(this), address(0xBEEF), 0);

        vm.expectRevert();
        Kyc(payable(address(c))).upgradeTo(b);

        vm.prank(address(0xBEEF));
        Kyc(payable(address(c))).upgradeTo(d);
        assertEq(_impl(address(c)), d);
    }

    function _impl(address proxy) internal view returns (address) {
        bytes32 slot = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
        return address(uint160(uint256(vm.load(proxy, slot))));
    }

    receive() external payable {}
}
