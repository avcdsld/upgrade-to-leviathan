// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Sanctions is Monstrum {
    mapping(address => bool) sanctioned;

    function requireNotSanctioned() external view {
        require(!sanctioned[msg.sender]);
    }
}
