// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract BehaviorScore is Leviathan {
    mapping(address => uint256) score;

    function scoreBehavior(address who) external {
        score[who] += 1;
    }
}
