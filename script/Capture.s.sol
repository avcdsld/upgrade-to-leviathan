// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import {Script} from "forge-std/Script.sol";
import {Renderer} from "../src/Renderer.sol";
import {World} from "../src/World.sol";

// Reads LIVE state on a fork and writes tokenURI(0) to deployments/stage-<STAGE>.txt.
// Run on a fork (no broadcast) so render() is not bound by the node's eth_call gas cap:
//   forge script script/Capture.s.sol --fork-url $SEPOLIA_RPC_URL
// env: WORLD (or RENDERER), STAGE
contract Capture is Script {
    function run() external {
        address renderer = vm.envOr("RENDERER", address(0));
        if (renderer == address(0)) {
            renderer = World(payable(vm.envAddress("WORLD"))).renderer();
        }
        string memory uri = Renderer(renderer).tokenURI();
        vm.writeFile(string.concat("deployments/stage-", vm.envString("STAGE"), ".txt"), uri);
    }
}
