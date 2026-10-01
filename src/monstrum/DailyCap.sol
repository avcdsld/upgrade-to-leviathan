// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Gather every man according to his eating. — Exodus 16:16

contract DailyCap is Monstrum {
    mapping(address => uint256) day;
    mapping(address => uint256) spent;

    function capDaily(address who, uint256 amount, uint256 max) public {
        uint256 today = block.timestamp / 1 days;
        if (day[who] != today) {
            day[who] = today;
            spent[who] = 0;
        }
        require(spent[who] + amount <= max);
        spent[who] += amount;
    }
}
