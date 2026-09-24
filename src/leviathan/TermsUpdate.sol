// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract TermsUpdate is Leviathan {
    bytes32 terms;

    function updateTerms(bytes32 newHash) external {
        terms = newHash;
    }
}
