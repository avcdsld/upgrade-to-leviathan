// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract HistoryRecall is Monstrum {
    mapping(address => mapping(uint256 => uint256)) balanceAt;

    function recallHistory(address who, uint256 blockNumber) external view returns (uint256) {
        return balanceAt[who][blockNumber];
    }
}
