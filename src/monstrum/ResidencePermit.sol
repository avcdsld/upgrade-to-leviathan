// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ResidencePermit is Monstrum {
    mapping(address => bool) resident;

    function requireResidencePermit() external view {
        require(resident[msg.sender]);
    }
}
