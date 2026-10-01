// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The stranger shall be as one born among you. — Leviticus 19:34

contract ResidencePermit is Monstrum {
    mapping(address => uint256) validUntil;

    function requireResidencePermit() public view {
        require(validUntil[msg.sender] >= block.timestamp);
    }
}
