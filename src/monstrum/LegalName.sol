// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// What's in a name? — Shakespeare, Romeo and Juliet

// ENS
contract LegalName is Monstrum {
    mapping(address => bytes32) node;

    function requireLegalName() public view {
        require(node[msg.sender] != 0);
    }
}
