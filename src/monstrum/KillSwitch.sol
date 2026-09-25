// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract KillSwitch is Monstrum {
    mapping(address => bool) dead;

    function killSwitch(address who) public {
        dead[who] = true;
    }
}
