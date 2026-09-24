// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract LegalName is Leviathan {
    mapping(address => string) name;

    function requireLegalName() external view {
        require(bytes(name[msg.sender]).length != 0);
    }
}
