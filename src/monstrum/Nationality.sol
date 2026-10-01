// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// That is no country for old men. — Yeats, Sailing to Byzantium

// Quadrata
contract Nationality is Monstrum {
    mapping(address => bytes32) country;

    function getAttributes(address user, bytes32 attribute) public view returns (bytes32) {
        return country[user];
    }
}
