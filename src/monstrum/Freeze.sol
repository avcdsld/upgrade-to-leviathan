// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Paxos USDP 0x8E870D67F660D95d5be530380D0eC0bd388289E1
contract Freeze is Monstrum {
    mapping(address => bool) frozen;

    event AddressFrozen(address indexed addr);

    function freeze(address _addr) public {
        frozen[_addr] = true;
        emit AddressFrozen(_addr);
    }
}
