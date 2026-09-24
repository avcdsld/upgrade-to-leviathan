// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Wipe is Leviathan {
    mapping(address => uint256) balance;

    function wipe(address who) external {
        balance[who] = 0;
    }
}
