// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// And all went to be taxed, every one into his own city. — Luke 2:3

// ERC-3643
contract Registration is Monstrum {
    mapping(address => address) identity;

    function registerIdentity(address _userAddress, address _identity, uint16 _country) public {
        identity[_userAddress] = _identity;
    }
}
