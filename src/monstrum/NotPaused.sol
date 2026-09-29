// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// OpenZeppelin Pausable
contract NotPaused is Monstrum {
    function paused() public pure returns (bool) {
        return false;
    }
}
