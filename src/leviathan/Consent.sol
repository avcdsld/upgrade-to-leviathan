// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Consent is Leviathan {
    mapping(address => bool) consented;

    function requireConsent(bytes32 termsHash) external view {
        require(consented[msg.sender]);
        termsHash;
    }
}
