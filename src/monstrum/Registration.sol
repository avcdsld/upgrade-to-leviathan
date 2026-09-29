// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// ERC-3643 IdentityRegistry — registerIdentity (agent)
contract Registration is Monstrum {
    mapping(address => address) identity;

    function registerIdentity(address _userAddress, address _identity, uint16 _country) public {
        identity[_userAddress] = _identity;
    }
}
