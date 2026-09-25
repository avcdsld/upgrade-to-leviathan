// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract TravelPermit is Monstrum {
    mapping(uint8 => mapping(uint8 => bool)) permitted;

    function requireTravelPermit(uint8 fromZone, uint8 toZone) external view {
        require(permitted[fromZone][toZone]);
    }
}
