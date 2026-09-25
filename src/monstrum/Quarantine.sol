// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Quarantine is Monstrum {
    mapping(address => uint256) held;

    function quarantineInflow(uint256 amount) external {
        held[msg.sender] += amount;
    }
}
