// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract BothAllowed is Leviathan {
    mapping(address => bool) allowed;

    function requireBothAllowed(address to) external view {
        require(allowed[msg.sender] && allowed[to]);
    }
}
