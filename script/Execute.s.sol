// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Script, console2} from "forge-std/Script.sol";
import {WorldComputer} from "../src/WorldComputer.sol";
import {Commons} from "../src/Commons.sol";

// Env: WORLD_COMPUTER (required), PRIVATE_KEY (or --private-key / --account on the CLI)
contract Execute is Script {
    function run() external {
        WorldComputer worldComputer = WorldComputer(payable(vm.envAddress("WORLD_COMPUTER")));
        uint256 n = worldComputer.citizenCount();
        bool[] memory done = worldComputer.states();

        uint256 pk = vm.envOr("PRIVATE_KEY", uint256(0));
        if (pk != 0) vm.startBroadcast(pk);
        else vm.startBroadcast();

        uint256 sent;
        for (uint256 id = 0; id < n; id++) {
            if (done[id]) continue;
            try Commons(payable(worldComputer.citizens(id))).execute() {
                sent++;
            } catch {}
        }
        if (!worldComputer.crowned()) {
            try worldComputer.crown() {} catch {}
        }

        vm.stopBroadcast();
        console2.log("upgraded this pass", sent);
    }
}
