// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract MixerTaint is Leviathan {
    mapping(address => bool) tainted;

    function flagMixerTaint(address who) external {
        tainted[who] = true;
    }
}
