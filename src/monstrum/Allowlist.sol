// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/utils/cryptography/MerkleProof.sol";
import "../Monstrum.sol";

// Before the Law stands a doorkeeper. — Kafka, Before the Law

contract Allowlist is Monstrum {
    function requireAllowlisted(bytes32 root, bytes32[] calldata proof) public view {
        require(MerkleProof.verify(proof, root, keccak256(abi.encodePacked(msg.sender))));
    }
}
