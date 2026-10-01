// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Be it unto me according to thy word. — Luke 1:38

contract Consent is Monstrum {
    mapping(address => bytes32) consented;

    function requireConsent(bytes32 termsHash) public view {
        require(consented[msg.sender] == termsHash && termsHash != 0);
    }
}
