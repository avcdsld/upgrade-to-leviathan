// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract CounterpartyScreening is Leviathan {
    mapping(address => bool) sanctioned;

    function screenCounterparty(address to) external view {
        require(!sanctioned[to]);
    }
}
