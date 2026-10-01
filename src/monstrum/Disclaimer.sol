// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I am innocent of the blood of this person: see ye to it. — Matthew 27:24

contract Disclaimer is Monstrum {
    mapping(address => bool) acknowledged;

    function requireDisclaimer() public view {
        require(acknowledged[msg.sender]);
    }
}
