// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// To every thing there is a season. — Ecclesiastes 3:1

contract RateLimit is Monstrum {
    mapping(address => uint256) windowStart;
    mapping(address => uint256) count;

    function rateLimit(address who) public {
        if (block.timestamp - windowStart[who] > 1 hours) {
            windowStart[who] = block.timestamp;
            count[who] = 0;
        }
        require(count[who] < 100);
        count[who]++;
    }
}
