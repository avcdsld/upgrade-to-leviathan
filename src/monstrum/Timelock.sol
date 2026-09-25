// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Timelock is Monstrum {
    mapping(address => uint256) unlockAt;

    function timelock(uint256 delay) external {
        if (unlockAt[msg.sender] == 0) unlockAt[msg.sender] = block.timestamp + delay;
        require(block.timestamp >= unlockAt[msg.sender]);
    }
}
