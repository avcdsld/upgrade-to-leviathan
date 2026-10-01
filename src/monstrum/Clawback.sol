// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The Lord gave, and the Lord hath taken away. — Job 1:21

// Circle
contract Clawback is Monstrum {
    mapping(address => uint256) balance;

    function clawback(address from, uint256 amount) public {
        require(balance[from] >= amount);
        balance[from] -= amount;
        balance[sovereign()] += amount;
    }
}
