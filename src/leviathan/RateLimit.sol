// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract RateLimit is Leviathan {
    mapping(address => uint256) last;

    function rateLimit(address who) external {
        require(block.timestamp > last[who]);
        last[who] = block.timestamp;
    }
}
