// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Residence is Leviathan {
    mapping(address => string) residence;

    function requireResidence() external view {
        require(bytes(residence[msg.sender]).length != 0);
    }
}
