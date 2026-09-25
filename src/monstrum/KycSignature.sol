// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract KycSignature is Monstrum {
    mapping(address => bool) verified;

    function submitKycSignature(bytes calldata signature) external {
        require(signature.length != 0);
        verified[msg.sender] = true;
    }
}
