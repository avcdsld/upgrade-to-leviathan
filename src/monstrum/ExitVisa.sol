// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ExitVisa is Monstrum {
    mapping(address => bool) granted;

    function requireExitVisa() public view {
        require(granted[msg.sender]);
    }
}
