// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// ERC-3643 IdentityRegistry — isVerified (KYC = claim topic 1)
contract Kyc is Monstrum {
    mapping(address => bool) verified;

    function isVerified(address _userAddress) public view returns (bool) {
        return verified[_userAddress];
    }
}
