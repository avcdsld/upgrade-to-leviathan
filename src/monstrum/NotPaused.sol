// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract NotPaused is Monstrum {
    mapping(address => bool) paused;

    function requireNotPaused() public view {
        require(!paused[msg.sender]);
    }
}
