// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I am a stranger and a sojourner with you. — Genesis 23:4

// Quadrata
contract Residence is Monstrum {
    mapping(address => bytes2) residency;

    function requireResidence() public view {
        require(residency[msg.sender] != 0);
    }
}
