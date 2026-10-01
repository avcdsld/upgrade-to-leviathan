// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import {Test} from "forge-std/Test.sol";
import {Commons} from "../src/Commons.sol";
import {World} from "../src/World.sol";
import {Renderer} from "../src/Renderer.sol";
import {Citizen} from "../src/Citizen.sol";
import {Clauses} from "../script/Clauses.sol";

// 100/100 reconstructs the canonical art byte-for-byte (the key acceptance test).
contract FullReconstructionTest is Test {
    uint256 constant SIZE = 12600;
    uint256 constant WIDTH = 140;
    uint256 constant HEIGHT = 90;

    function test_reconstruct() public {
        Commons commons = new Commons();
        string[100] memory names = Clauses.names();
        address[] memory tos = new address[](100);
        for (uint256 i = 0; i < 100; i++) {
            bytes memory code = vm.getCode(names[i]);
            address to;
            assembly {
                to := create(0, add(code, 0x20), mload(code))
            }
            require(to != address(0), "clause deploy");
            tos[i] = to;
        }

        string memory j = vm.readFile("art/constellations.json");
        bytes memory data = abi.encodeWithSignature("initialize()");
        uint64 t = uint64(block.timestamp + 1);

        // World is deployed last; predict its address so citizens/renderer can point at it.
        address world = vm.computeCreateAddress(address(this), vm.getNonce(address(this)) + 101);
        Renderer renderer = new Renderer(world);
        address[] memory cs = new address[](100);
        for (uint256 i = 0; i < 100; i++) {
            string memory base = string.concat("$[", vm.toString(i), "]");
            bytes32[2] memory body = [
                bytes32(vm.parseJsonUint(j, string.concat(base, ".lo"))),
                bytes32(vm.parseJsonUint(j, string.concat(base, ".hi")))
            ];
            cs[i] = address(new Citizen(address(commons), data, world, body, uint16(i), tos[i], t));
        }
        World wc = new World(cs, address(renderer));
        require(address(wc) == world, "world addr");

        vm.warp(block.timestamp + 2);
        assertEq(wc.executed(), 0);
        for (uint256 i = 0; i < 100; i++) {
            Commons(payable(wc.citizens(i))).execute();
        }
        assertEq(wc.executed(), 100);
        assertEq(wc.population(), 100);

        bytes memory canvas = bytes(renderer.render());
        bytes memory art = _art();
        bytes memory flat = new bytes(SIZE);
        uint256 stride = WIDTH + 1;
        for (uint256 y = 0; y < HEIGHT; y++) {
            for (uint256 x = 0; x < WIDTH; x++) {
                flat[y * WIDTH + x] = canvas[y * stride + x];
            }
        }
        assertEq(keccak256(flat), keccak256(art));
    }

    function _art() internal view returns (bytes memory art) {
        bytes memory f = bytes(vm.readFile("art/leviathan.txt"));
        art = new bytes(SIZE);
        uint256 k;
        for (uint256 i = 0; i < f.length; i++) {
            if (f[i] != 0x0a) art[k++] = f[i];
        }
        require(k == SIZE, "art size");
    }
}
