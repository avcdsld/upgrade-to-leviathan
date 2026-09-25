// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Watchlist is Monstrum {
    mapping(address => bool) watched;

    function watchlist(address who) external {
        watched[who] = true;
    }
}
