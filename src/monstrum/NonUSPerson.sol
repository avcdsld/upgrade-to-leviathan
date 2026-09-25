// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract NonUSPerson is Monstrum {
    mapping(address => bool) usPerson;

    function requireNotUSPerson() external view {
        require(!usPerson[msg.sender]);
    }
}
