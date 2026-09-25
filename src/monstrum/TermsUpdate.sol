// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract TermsUpdate is Monstrum {
    mapping(address => bytes32) terms;

    function updateTerms(bytes32 newHash) public {
        terms[msg.sender] = newHash;
    }
}
