// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract WithdrawBlock is Monstrum {
    bool blocked;

    function blockWithdraw() external {
        blocked = true;
    }
}
