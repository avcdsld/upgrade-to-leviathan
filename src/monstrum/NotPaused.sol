// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// All is for the best in the best of all possible worlds. — Voltaire, Candide

// OpenZeppelin
contract NotPaused is Monstrum {
    function paused() public pure returns (bool) {
        return false;
    }
}
