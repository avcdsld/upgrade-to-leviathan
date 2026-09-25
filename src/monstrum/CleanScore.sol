// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract CleanScore is Monstrum {
    mapping(address => uint8) score;

    function requireCleanScore(uint8 min) external view {
        require(score[msg.sender] >= min);
    }
}
