// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// When I was a child, I spake as a child. — 1 Corinthians 13:11

// Quadrata
contract DateOfBirth is Monstrum {
    mapping(address => uint256) bornAt;

    function requireDateOfBirth() public view {
        require(bornAt[msg.sender] != 0 && block.timestamp - bornAt[msg.sender] >= 18 * 365 days);
    }
}
