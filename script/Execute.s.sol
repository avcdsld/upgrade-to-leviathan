// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import {Script, console2} from "forge-std/Script.sol";
import {World} from "../src/World.sol";
import {Commons} from "../src/Commons.sol";

// Env: WORLD (required), PRIVATE_KEY (or --private-key / --account on the CLI)
contract Execute is Script {
    function run() external {
        World world = World(payable(vm.envAddress("WORLD")));
        uint256 n = world.citizenCount();
        bool[] memory done = world.states();

        uint256 pk = vm.envOr("PRIVATE_KEY", uint256(0));
        if (pk != 0) vm.startBroadcast(pk);
        else vm.startBroadcast();

        uint256 sent;
        for (uint256 id = 0; id < n; id++) {
            if (done[id]) continue;
            try Commons(payable(world.citizens(id))).execute() {
                sent++;
            } catch {}
        }
        try world.crown() {} catch {}

        vm.stopBroadcast();
        console2.log("upgraded this pass", sent);
    }
}
