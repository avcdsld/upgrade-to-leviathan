// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Tier is Monstrum {
    mapping(address => uint8) level;

    function requireVerifiedLevel(uint8 tier) external view {
        require(level[msg.sender] >= tier);
    }
}
