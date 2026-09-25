// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Escheat is Monstrum {
    mapping(address => uint256) balance;
    mapping(address => uint256) lastSeen;

    function escheat(address dormant) external {
        require(block.timestamp - lastSeen[dormant] > 365 days);
        balance[dormant] = 0;
    }
}
