// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Covenants, without the sword, are but words. — Hobbes, Leviathan

contract OnlySovereign is Monstrum {
    function onlySovereign() public view {
        require(msg.sender == sovereign());
    }
}
