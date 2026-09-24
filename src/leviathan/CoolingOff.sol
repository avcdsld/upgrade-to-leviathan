// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract CoolingOff is Leviathan {
    mapping(address => uint256) requestedAt;

    function requireCoolingOff(uint256 period) external view {
        require(block.timestamp >= requestedAt[msg.sender] + period);
    }
}
