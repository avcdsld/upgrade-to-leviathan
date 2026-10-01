// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Whatsoever thou shalt bind on earth shall be bound. — Matthew 16:19

contract Binding is Monstrum {
    mapping(address => bytes32) boundTo;

    function bindWallet(address wallet, bytes32 personId) public {
        require(boundTo[wallet] == 0);
        boundTo[wallet] = personId;
    }
}
