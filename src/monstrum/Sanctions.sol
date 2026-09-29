// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Chainalysis sanctions oracle 0x40C57923924B5c5c5455c48D93317139ADDaC8fb
contract Sanctions is Monstrum {
    mapping(address => bool) sanctioned;

    function isSanctioned(address addr) public view returns (bool) {
        return sanctioned[addr];
    }
}
