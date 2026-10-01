// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// That which ye have spoken shall be proclaimed upon the housetops. — Luke 12:3

contract Reporting is Monstrum {
    event Report(address who, uint256 amount);

    function emitReport(address who, uint256 amount) public {
        emit Report(who, amount);
    }
}
