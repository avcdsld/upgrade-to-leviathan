// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Mine hour is not yet come. — John 2:4

// OpenZeppelin
contract Timelock is Monstrum {
    mapping(bytes32 => uint256) readyAt;

    function schedule(bytes32 id, uint256 delay) public {
        require(readyAt[id] == 0);
        readyAt[id] = block.timestamp + delay;
    }

    function execute(bytes32 id) public view {
        require(readyAt[id] != 0 && block.timestamp >= readyAt[id]);
    }
}
