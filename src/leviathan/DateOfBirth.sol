// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract DateOfBirth is Leviathan {
    mapping(address => uint64) born;

    function requireDateOfBirth() external view {
        require(born[msg.sender] != 0);
    }
}
