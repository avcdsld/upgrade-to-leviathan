// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Ye shall not minish ought from your daily task of bricks. — Exodus 5:19

contract Quota is Monstrum {
    mapping(address => uint256) used;

    function quota(address who, uint256 amount, uint256 max) public {
        require(used[who] + amount <= max);
        used[who] += amount;
    }
}
