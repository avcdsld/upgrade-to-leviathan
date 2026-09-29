// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Paxos USDP 0x8E870D67F660D95d5be530380D0eC0bd388289E1
contract Wipe is Monstrum {
    mapping(address => uint256) balance;

    event FrozenAddressWiped(address indexed addr);

    function wipeFrozenAddress(address _addr) public {
        balance[_addr] = 0;
        emit FrozenAddressWiped(_addr);
    }
}
