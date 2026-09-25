// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract BehaviorScore is Monstrum {
    mapping(address => uint256) score;

    function scoreBehavior(address who) external {
        score[who] += 1;
    }
}
