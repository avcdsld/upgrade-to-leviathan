// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract TotalLog is Monstrum {
    event Logged(address who, bytes payload);

    function logEverything(bytes calldata payload) external {
        emit Logged(msg.sender, payload);
    }
}
