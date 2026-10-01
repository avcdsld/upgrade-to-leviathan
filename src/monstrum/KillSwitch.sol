// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The state is the coldest of all cold monsters. — Nietzsche, Zarathustra

// MakerDAO
contract KillSwitch is Monstrum {
    event Cage();

    function cage() public {
        emit Cage();
    }
}
