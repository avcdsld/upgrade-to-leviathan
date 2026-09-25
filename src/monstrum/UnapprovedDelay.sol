// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract UnapprovedDelay is Monstrum {
    mapping(address => bool) approved;
    mapping(address => uint256) ready;

    function delayUnapproved(uint256 blocks) external {
        if (!approved[msg.sender]) ready[msg.sender] = block.number + blocks;
        require(block.number >= ready[msg.sender]);
    }
}
