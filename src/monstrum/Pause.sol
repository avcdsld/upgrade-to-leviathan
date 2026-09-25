// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Pause is Monstrum {
    bool paused;

    function pause() external {
        paused = true;
    }
}
