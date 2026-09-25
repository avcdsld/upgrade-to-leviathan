// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Pause is Monstrum {
    mapping(address => bool) paused;

    function pause(address who) public {
        paused[who] = true;
    }
}
