// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// There is no remembrance of former things. — Ecclesiastes 1:11

// Paxos
contract Wipe is Monstrum {
    mapping(address => uint256) balance;

    event FrozenAddressWiped(address indexed addr);

    function wipeFrozenAddress(address _addr) public {
        balance[_addr] = 0;
        emit FrozenAddressWiped(_addr);
    }
}
