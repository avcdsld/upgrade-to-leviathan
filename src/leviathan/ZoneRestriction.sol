// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ZoneRestriction is Leviathan {
    mapping(address => uint8) zone;

    function restrictToZone(uint8 zoneId) external view {
        require(zone[msg.sender] == zoneId);
    }
}
