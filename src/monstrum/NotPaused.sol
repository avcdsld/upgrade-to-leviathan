// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract NotPaused is Monstrum {
    bool paused;

    function requireNotPaused() external view {
        require(!paused);
    }
}
