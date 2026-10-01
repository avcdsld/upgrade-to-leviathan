// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Can two walk together, except they be agreed? — Amos 3:3

contract BothAllowed is Monstrum {
    mapping(address => bool) allowed;

    function requireBothAllowed(address to) public view {
        require(allowed[msg.sender] && allowed[to]);
    }
}
