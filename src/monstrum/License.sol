// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Thou couldest have no power, except it were given thee from above. — John 19:11

contract License is Monstrum {
    mapping(address => uint256) licensedUntil;

    function requireLicense() public view {
        require(licensedUntil[msg.sender] >= block.timestamp);
    }
}
