// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Consent is Monstrum {
    mapping(address => bool) consented;

    function requireConsent(bytes32 termsHash) external view {
        require(consented[msg.sender]);
        termsHash;
    }
}
