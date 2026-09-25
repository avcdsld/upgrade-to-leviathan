// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Bond is Monstrum {
    mapping(address => uint256) posted;

    function requireBonded(uint256 min) external view {
        require(posted[msg.sender] >= min);
    }
}
