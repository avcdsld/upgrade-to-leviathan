// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Until seventy times seven. — Matthew 18:22

// Worldcoin
contract ActionCap is Monstrum {
    mapping(uint256 => uint256) actions;

    function capActionsPerHuman(uint256 nullifierHash, uint256 max) public {
        require(actions[nullifierHash] < max);
        actions[nullifierHash]++;
    }
}
