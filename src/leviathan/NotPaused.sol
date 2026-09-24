// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract NotPaused is Leviathan {
    bool paused;

    function requireNotPaused() external view {
        require(!paused);
    }
}
