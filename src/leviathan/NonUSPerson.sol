// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract NonUSPerson is Leviathan {
    mapping(address => bool) usPerson;

    function requireNotUSPerson() external view {
        require(!usPerson[msg.sender]);
    }
}
