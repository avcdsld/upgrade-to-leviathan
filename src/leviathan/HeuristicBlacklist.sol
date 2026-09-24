// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract HeuristicBlacklist is Leviathan {
    mapping(bytes32 => bool) filtered;

    function blacklistByHeuristic(bytes32 pattern) external {
        filtered[pattern] = true;
    }
}
