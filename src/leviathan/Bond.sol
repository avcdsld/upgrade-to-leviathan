// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Bond is Leviathan {
    mapping(address => uint256) posted;

    function requireBonded(uint256 min) external view {
        require(posted[msg.sender] >= min);
    }
}
