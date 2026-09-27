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
        string memory j = vm.readFile("art/constellations.json");
        baseTime = uint64(block.timestamp + 100);

        commons = new Commons();
        address[] memory tos = new address[](3);
        tos[0] = address(new Kyc());
        tos[1] = address(new Sanctions());
        tos[2] = address(new Finalization());

        // World is deployed last; predict its address so citizens/renderer can point at it.
        address world = vm.computeCreateAddress(address(this), vm.getNonce(address(this)) + 4);
        renderer = new Renderer(world);
        address[] memory cs = new address[](3);
        for (uint256 i = 0; i < 3; i++) {
            cs[i] = _citizen(j, i, world, tos[i]);
        }
        wc = new World(cs, address(renderer));
        require(address(wc) == world, "world addr");
    }

    function _citizen(string memory j, uint256 i, address world, address to) internal returns (address) {
        bytes32[2] memory body = [
            bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].lo"))),
            bytes32(vm.parseJsonUint(j, string.concat("$[", vm.toString(i), "].hi")))
        ];
        uint64 t = baseTime + INTERVAL * uint64(i);
        bytes memory data = abi.encodeWithSignature("initialize()");
        return address(new Citizen{value: BOUNTY}(address(commons), data, world, body, uint16(i), to, t));
    }

    function _proxy(uint256 id) internal view returns (Citizen) {
        return Citizen(payable(wc.citizens(id)));
    }

    function _impl(address proxy) internal view returns (address) {
        bytes32 slot = 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc;
        return address(uint160(uint256(vm.load(proxy, slot))));
    }

    function _executed(Citizen c) internal view returns (bool) {
        return _impl(address(c)) == c.to();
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

        assertTrue(_executed(c));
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
        assertFalse(_executed(c));

        vm.warp(t);
        Commons(payable(address(c))).execute();
        assertTrue(_executed(c));
    }

    function test_MintedAtFounding() public {
        assertEq(wc.ownerOf(0), address(this));
        for (uint256 id = 0; id < 3; id++) {
            vm.warp(baseTime + INTERVAL * id + 1);
            Commons(payable(wc.citizens(id))).execute();
            assertTrue(_executed(_proxy(id)));
        }
    }

    // Phase one (the commons) is open to anyone; thereafter only the crown — token 0 — may re-dress.
    function test_Enclosure_thenSovereign() public {
        Citizen c = _proxy(0);
        vm.warp(baseTime + 1);
        vm.prank(address(0xBEEF));
        Commons(payable(address(c))).execute();
        assertTrue(_executed(c));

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

    // The renderer is not sealed: only the crown (token 0) may replace it.
    function test_SetRenderer_onlyCrown() public {
        address r2 = address(new Renderer(address(wc)));
        vm.prank(address(0xBEEF));
        vm.expectRevert();
        wc.setRenderer(r2);
        wc.setRenderer(r2);
        assertEq(wc.renderer(), r2);
    }

    receive() external payable {}
}
