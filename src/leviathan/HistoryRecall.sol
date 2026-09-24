// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract HistoryRecall is Leviathan {
    mapping(address => mapping(uint256 => uint256)) balanceAt;

    function recallHistory(address who, uint256 blockNumber) external view returns (uint256) {
        return balanceAt[who][blockNumber];
    }
}
