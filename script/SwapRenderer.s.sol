// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import {Script, console2} from "forge-std/Script.sol";
import {Renderer} from "../src/Renderer.sol";
import {World} from "../src/World.sol";

// Deploys a fresh Renderer and points the World at it (sovereign-only setRenderer).
// env: WORLD, PRIVATE_KEY
contract SwapRenderer is Script {
    function run() external {
        address world = vm.envAddress("WORLD");
        uint256 pk = vm.envOr("PRIVATE_KEY", uint256(0));
        if (pk != 0) vm.startBroadcast(pk);
        else vm.startBroadcast();

        Renderer r = new Renderer(world);
        World(payable(world)).setRenderer(address(r));

        vm.stopBroadcast();
        console2.log("renderer", address(r));
    }
}
