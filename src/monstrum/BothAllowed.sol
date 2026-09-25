// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract BothAllowed is Monstrum {
    mapping(address => bool) allowed;

    function requireBothAllowed(address to) external view {
        require(allowed[msg.sender] && allowed[to]);
    }
}
