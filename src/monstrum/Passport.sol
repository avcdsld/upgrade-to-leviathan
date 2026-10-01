// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I met a traveller from an antique land. — Shelley, Ozymandias

contract Passport is Monstrum {
    mapping(address => bytes32) passportHash;

    function requirePassportNumber() public view {
        require(passportHash[msg.sender] != 0);
    }
}
