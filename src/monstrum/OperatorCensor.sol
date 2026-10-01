// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I will spew thee out of my mouth. — Revelation 3:16

// OpenSea
contract OperatorCensor is Monstrum {
    mapping(address => mapping(address => bool)) filtered;

    function updateOperators(address registrant, address[] calldata operators, bool filter) public {
        for (uint256 i = 0; i < operators.length; i++) {
            filtered[registrant][operators[i]] = filter;
        }
    }
}
