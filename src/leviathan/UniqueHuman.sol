// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract UniqueHuman is Leviathan {
    mapping(address => bool) counted;

    function requireUniqueHuman() external {
        require(!counted[msg.sender]);
        counted[msg.sender] = true;
    }
}
