// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Sign it with your blood. — Goethe, Faust

contract KycSignature is Monstrum {
    mapping(bytes32 => bool) used;

    function submitKycSignature(bytes32 hash, uint8 v, bytes32 r, bytes32 s) public {
        require(!used[hash] && ecrecover(hash, v, r, s) == sovereign());
        used[hash] = true;
    }
}
