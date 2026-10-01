// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Fixed fast in ice. — Dante, Inferno

// Paxos
contract Freeze is Monstrum {
    mapping(address => bool) frozen;

    event AddressFrozen(address indexed addr);

    function freeze(address _addr) public {
        frozen[_addr] = true;
        emit AddressFrozen(_addr);
    }
}
