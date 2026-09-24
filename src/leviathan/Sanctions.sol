// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Sanctions is Leviathan {
    mapping(address => bool) sanctioned;

    function requireNotSanctioned() external view {
        require(!sanctioned[msg.sender]);
    }
}
