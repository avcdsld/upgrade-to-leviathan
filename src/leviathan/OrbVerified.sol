// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract OrbVerified is Leviathan {
    mapping(address => bool) scanned;

    function requireOrbVerified() external view {
        require(scanned[msg.sender]);
    }
}
