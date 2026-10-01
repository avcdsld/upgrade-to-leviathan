// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Now we see through a glass, darkly. — 1 Corinthians 13:12

// Worldcoin
contract OrbVerified is Monstrum {
    mapping(address => bool) orbVerified;

    function requireOrbVerified() public view {
        require(orbVerified[msg.sender]);
    }
}
