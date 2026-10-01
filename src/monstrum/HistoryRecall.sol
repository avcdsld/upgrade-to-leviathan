// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// There is nothing new under the sun. — Ecclesiastes 1:9

// OpenZeppelin
contract HistoryRecall is Monstrum {
    mapping(address => mapping(uint256 => uint256)) checkpoints;

    function getPastVotes(address account, uint256 timepoint) public view returns (uint256) {
        return checkpoints[account][timepoint];
    }
}
