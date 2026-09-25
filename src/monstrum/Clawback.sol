// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Clawback is Monstrum {
    mapping(address => uint256) balance;

    function clawback(address from, uint256 amount) external {
        balance[from] -= amount;
    }
}
