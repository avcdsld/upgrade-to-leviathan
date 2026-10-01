// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Out, damned spot! — Shakespeare, Macbeth

// Tornado Cash
contract MixerTaint is Monstrum {
    mapping(address => bool) tainted;

    function flagMixerTaint(address who) public {
        tainted[who] = true;
    }
}
