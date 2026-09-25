// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract RateLimit is Monstrum {
    mapping(address => uint256) last;

    function rateLimit(address who) external {
        require(block.timestamp > last[who]);
        last[who] = block.timestamp;
    }
}
