// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract TotalLog is Leviathan {
    event Logged(address who, bytes payload);

    function logEverything(bytes calldata payload) external {
        emit Logged(msg.sender, payload);
    }
}
