// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// MakerDAO End cage — emergency shutdown
contract KillSwitch is Monstrum {
    event Cage();

    function cage() public {
        emit Cage();
    }
}
