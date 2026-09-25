// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract DailyCap is Monstrum {
    mapping(address => uint256) spentToday;

    function capDaily(address who, uint256 max) external view {
        require(spentToday[who] <= max);
    }
}
