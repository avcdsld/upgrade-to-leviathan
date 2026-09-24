// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract BlackFunds is Leviathan {
    mapping(address => uint256) balance;

    function destroyBlackFunds(address who) external {
        balance[who] = 0;
    }
}
