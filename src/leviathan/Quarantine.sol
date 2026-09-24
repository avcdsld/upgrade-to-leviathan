// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Quarantine is Leviathan {
    mapping(address => uint256) held;

    function quarantineInflow(uint256 amount) external {
        held[msg.sender] += amount;
    }
}
