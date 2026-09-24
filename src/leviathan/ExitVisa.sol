// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ExitVisa is Leviathan {
    mapping(address => bool) granted;

    function requireExitVisa() external view {
        require(granted[msg.sender]);
    }
}
