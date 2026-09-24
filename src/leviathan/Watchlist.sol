// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Watchlist is Leviathan {
    mapping(address => bool) watched;

    function watchlist(address who) external {
        watched[who] = true;
    }
}
