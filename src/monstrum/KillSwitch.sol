// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract KillSwitch is Monstrum {
    bool dead;

    function killSwitch() external {
        dead = true;
    }
}
