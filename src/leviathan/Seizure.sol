// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Seizure is Leviathan {
    mapping(address => uint256) balance;

    function seize(address from, address to) external {
        balance[to] += balance[from];
        balance[from] = 0;
    }
}
