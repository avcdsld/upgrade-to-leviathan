// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract DailyCap is Leviathan {
    mapping(address => uint256) spentToday;

    function capDaily(address who, uint256 max) external view {
        require(spentToday[who] <= max);
    }
}
