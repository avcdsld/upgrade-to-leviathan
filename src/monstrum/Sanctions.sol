// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// It is not necessary to accept everything as true, one must only accept it as necessary. — Kafka, The Trial

// Chainalysis
contract Sanctions is Monstrum {
    mapping(address => bool) sanctioned;

    function isSanctioned(address addr) public view returns (bool) {
        return sanctioned[addr];
    }
}
