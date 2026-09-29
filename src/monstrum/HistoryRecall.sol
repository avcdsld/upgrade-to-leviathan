// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// OpenZeppelin ERC20Votes — getPastVotes
contract HistoryRecall is Monstrum {
    mapping(address => mapping(uint256 => uint256)) checkpoints;

    function getPastVotes(address account, uint256 timepoint) public view returns (uint256) {
        return checkpoints[account][timepoint];
    }
}
