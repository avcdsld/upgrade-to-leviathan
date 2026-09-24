// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ProofOfAddress is Leviathan {
    mapping(address => bytes32) bill;

    function requireProofOfAddress() external view {
        require(bill[msg.sender] != bytes32(0));
    }
}
