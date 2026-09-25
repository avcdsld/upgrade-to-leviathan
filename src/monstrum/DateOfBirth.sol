// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract DateOfBirth is Monstrum {
    mapping(address => uint64) born;

    function requireDateOfBirth() external view {
        require(born[msg.sender] != 0);
    }
}
