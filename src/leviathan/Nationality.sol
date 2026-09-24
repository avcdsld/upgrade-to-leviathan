// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Nationality is Leviathan {
    mapping(address => bytes2) nationality;

    function requireNationality() external view {
        require(nationality[msg.sender] != bytes2(0));
    }
}
