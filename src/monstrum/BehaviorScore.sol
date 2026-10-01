// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Weighed in the balances, and found wanting. — Daniel 5:27

contract BehaviorScore is Monstrum {
    mapping(address => int256) score;

    function scoreBehavior(address who, int256 delta) public {
        score[who] += delta;
    }
}
