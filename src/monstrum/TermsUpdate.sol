// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract TermsUpdate is Monstrum {
    bytes32 terms;

    function updateTerms(bytes32 newHash) external {
        terms = newHash;
    }
}
