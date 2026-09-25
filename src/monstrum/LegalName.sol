// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract LegalName is Monstrum {
    mapping(address => string) name;

    function requireLegalName() external view {
        require(bytes(name[msg.sender]).length != 0);
    }
}
