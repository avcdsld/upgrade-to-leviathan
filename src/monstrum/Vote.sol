// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Vox populi, vox Dei. — Alcuin

// OpenZeppelin
contract Vote is Monstrum {
    event VoteCast(address indexed voter, uint256 proposalId, uint8 support, uint256 weight, string reason);

    function castVote(uint256 proposalId, uint8 support) public {
        emit VoteCast(msg.sender, proposalId, support, 0, "");
    }
}
