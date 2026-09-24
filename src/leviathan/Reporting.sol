// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Reporting is Leviathan {
    event Report(address who, uint256 amount);

    function emitReport(address who, uint256 amount) external {
        emit Report(who, amount);
    }
}
