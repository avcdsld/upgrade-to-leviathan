// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// In my Father's house are many mansions. — John 14:2

contract Tier is Monstrum {
    mapping(address => uint8) level;

    function requireVerifiedLevel(uint8 tier) public view {
        require(level[msg.sender] >= tier);
    }
}
