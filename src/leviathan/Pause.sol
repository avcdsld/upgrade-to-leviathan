// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Pause is Leviathan {
    bool paused;

    function pause() external {
        paused = true;
    }
}
