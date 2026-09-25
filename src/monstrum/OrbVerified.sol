// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract OrbVerified is Monstrum {
    mapping(address => bool) scanned;

    function requireOrbVerified() external view {
        require(scanned[msg.sender]);
    }
}
