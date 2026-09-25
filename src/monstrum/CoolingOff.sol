// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract CoolingOff is Monstrum {
    mapping(address => uint256) requestedAt;

    function requireCoolingOff(uint256 period) external view {
        require(block.timestamp >= requestedAt[msg.sender] + period);
    }
}
