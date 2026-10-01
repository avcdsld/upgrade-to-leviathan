// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// No man cometh unto the Father, but by me. — John 14:6

// ERC-2771
contract ApprovedRelay is Monstrum {
    mapping(address => bool) trustedForwarder;

    function requireApprovedRelay() public view {
        require(trustedForwarder[msg.sender]);
    }
}
