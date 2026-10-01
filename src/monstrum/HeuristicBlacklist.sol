// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Suspicion always haunts the guilty mind. — Shakespeare, Henry VI

// TRM Labs
contract HeuristicBlacklist is Monstrum {
    mapping(address => bytes32) matchedPattern;

    function blacklistByHeuristic(address who, bytes32 pattern) public {
        matchedPattern[who] = pattern;
    }
}
