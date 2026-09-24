// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract WithdrawBlock is Leviathan {
    bool blocked;

    function blockWithdraw() external {
        blocked = true;
    }
}
