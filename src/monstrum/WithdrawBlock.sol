// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract WithdrawBlock is Monstrum {
    mapping(address => bool) blocked;

    function blockWithdraw(address who) public {
        blocked[who] = true;
    }
}
