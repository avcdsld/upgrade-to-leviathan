// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Reporting is Monstrum {
    event Report(address who, uint256 amount);

    function emitReport(address who, uint256 amount) external {
        emit Report(who, amount);
    }
}
