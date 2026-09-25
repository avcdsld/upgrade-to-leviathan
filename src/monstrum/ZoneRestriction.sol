// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ZoneRestriction is Monstrum {
    mapping(address => uint8) zone;

    function restrictToZone(uint8 zoneId) external view {
        require(zone[msg.sender] == zoneId);
    }
}
