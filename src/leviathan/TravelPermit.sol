// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract TravelPermit is Leviathan {
    mapping(uint8 => mapping(uint8 => bool)) permitted;

    function requireTravelPermit(uint8 fromZone, uint8 toZone) external view {
        require(permitted[fromZone][toZone]);
    }
}
