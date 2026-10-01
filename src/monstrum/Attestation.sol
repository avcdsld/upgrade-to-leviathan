// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// What I have written, I have written. — John 19:22

// EAS
contract Attestation is Monstrum {
    struct AttestationRequestData {
        address recipient;
        uint64 expirationTime;
        bool revocable;
        bytes32 refUID;
        bytes data;
        uint256 value;
    }

    struct AttestationRequest {
        bytes32 schema;
        AttestationRequestData data;
    }

    function attest(AttestationRequest calldata request) public payable returns (bytes32) {
        return keccak256(abi.encode(request, msg.sender, block.timestamp));
    }
}
