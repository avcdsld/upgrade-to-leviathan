// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract CounterpartyScreening is Monstrum {
    mapping(address => bool) sanctioned;

    function screenCounterparty(address to) external view {
        require(!sanctioned[to]);
    }
}
