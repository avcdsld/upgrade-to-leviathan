// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Blessed are the pure in heart. — Matthew 5:8

contract CleanScore is Monstrum {
    mapping(address => int256) score;

    function requireCleanScore(int256 min) public view {
        require(score[msg.sender] >= min);
    }
}
