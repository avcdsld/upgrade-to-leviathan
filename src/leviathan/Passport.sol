// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Passport is Leviathan {
    mapping(address => string) number;

    function requirePassportNumber() external view {
        require(bytes(number[msg.sender]).length != 0);
    }
}
