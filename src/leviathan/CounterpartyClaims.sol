// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract CounterpartyClaims is Leviathan {
    mapping(address => bool) verified;

    function requireCounterpartyClaims(address to) external view {
        require(verified[to]);
    }
}
