// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract GlobalUpgrade is Monstrum {
    mapping(address => address) implementation;

    function upgradeAll(address impl) public {
        implementation[msg.sender] = impl;
    }
}
