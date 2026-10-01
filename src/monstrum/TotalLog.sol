// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The books were opened. — Revelation 20:12

contract TotalLog is Monstrum {
    event Logged(address who, bytes payload);

    function logEverything(bytes calldata payload) public {
        emit Logged(msg.sender, payload);
    }
}
