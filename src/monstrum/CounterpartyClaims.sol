// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract CounterpartyClaims is Monstrum {
    mapping(address => bool) verified;

    function requireCounterpartyClaims(address to) public view {
        require(verified[to]);
    }
}
