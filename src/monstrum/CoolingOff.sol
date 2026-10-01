// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Tarry ye, until ye be endued with power. — Luke 24:49

contract CoolingOff is Monstrum {
    mapping(address => uint256) requestedAt;

    function requestWithdrawal() public {
        requestedAt[msg.sender] = block.timestamp;
    }

    function withdraw() public view {
        require(requestedAt[msg.sender] != 0 && block.timestamp >= requestedAt[msg.sender] + 7 days);
    }
}
