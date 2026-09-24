// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Acceptance is Leviathan {
    mapping(address => bytes32) accepted;

    function accept(bytes32 termsHash) external {
        accepted[msg.sender] = termsHash;
    }
}
