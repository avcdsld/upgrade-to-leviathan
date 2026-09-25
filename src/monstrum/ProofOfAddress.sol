// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ProofOfAddress is Monstrum {
    mapping(address => bytes32) bill;

    function requireProofOfAddress() external view {
        require(bill[msg.sender] != bytes32(0));
    }
}
