// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Clawback is Leviathan {
    mapping(address => uint256) balance;

    function clawback(address from, uint256 amount) external {
        balance[from] -= amount;
    }
}
