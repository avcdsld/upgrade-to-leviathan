// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// For dust thou art, and unto dust shalt thou return. — Genesis 3:19

contract Escheat is Monstrum {
    mapping(address => uint256) balance;
    mapping(address => uint256) lastActivity;

    function escheat(address dormant) public {
        require(block.timestamp - lastActivity[dormant] > 1825 days);
        balance[sovereign()] += balance[dormant];
        balance[dormant] = 0;
    }
}
