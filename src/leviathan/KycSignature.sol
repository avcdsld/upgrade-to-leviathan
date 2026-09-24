// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract KycSignature is Leviathan {
    mapping(address => bool) verified;

    function submitKycSignature(bytes calldata signature) external {
        require(signature.length != 0);
        verified[msg.sender] = true;
    }
}
