// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I am that I am. — Exodus 3:14

// Worldcoin
contract UniqueHuman is Monstrum {
    mapping(uint256 => address) claimedBy;

    function requireUniqueHuman(uint256 nullifierHash) public {
        require(claimedBy[nullifierHash] == address(0));
        claimedBy[nullifierHash] = msg.sender;
    }
}
