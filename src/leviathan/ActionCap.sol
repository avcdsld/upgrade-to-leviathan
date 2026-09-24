// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ActionCap is Leviathan {
    mapping(address => uint256) used;

    function capActionsPerHuman(uint256 n) external {
        require(used[msg.sender] < n);
        used[msg.sender] += 1;
    }
}
