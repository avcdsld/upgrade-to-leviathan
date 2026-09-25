// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract UniqueHuman is Monstrum {
    mapping(address => bool) counted;

    function requireUniqueHuman() external {
        require(!counted[msg.sender]);
        counted[msg.sender] = true;
    }
}
