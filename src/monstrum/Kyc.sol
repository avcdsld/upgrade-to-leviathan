// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I know thee who thou art. — Luke 4:34

// ERC-3643
contract Kyc is Monstrum {
    mapping(address => bool) verified;

    function isVerified(address _userAddress) public view returns (bool) {
        return verified[_userAddress];
    }
}
