// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The Son of man hath not where to lay his head. — Matthew 8:20

contract ProofOfAddress is Monstrum {
    mapping(address => bytes32) documentHash;

    function requireProofOfAddress() public view {
        require(documentHash[msg.sender] != 0);
    }
}
