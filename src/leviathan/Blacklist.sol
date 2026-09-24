// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Blacklist is Leviathan {
    mapping(address => bool) blacklisted;

    function addBlackList(address who) external {
        blacklisted[who] = true;
    }
}
