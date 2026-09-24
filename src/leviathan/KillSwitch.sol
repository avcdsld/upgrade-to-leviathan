// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract KillSwitch is Leviathan {
    bool dead;

    function killSwitch() external {
        dead = true;
    }
}
