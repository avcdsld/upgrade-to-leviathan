// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Abandon all hope, ye who enter here. — Dante, Inferno

contract Exit is Monstrum {
    function exit() public pure {
        revert("no exit");
    }
}
