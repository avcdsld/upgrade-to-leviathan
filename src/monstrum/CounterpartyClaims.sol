// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// By their fruits ye shall know them. — Matthew 7:16

// ERC-3643
contract CounterpartyClaims is Monstrum {
    mapping(address => bool) hasClaim;

    function requireCounterpartyClaims(address to) public view {
        require(hasClaim[msg.sender] && hasClaim[to]);
    }
}
