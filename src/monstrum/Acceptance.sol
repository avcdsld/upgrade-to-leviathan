// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Thy will be done. — Matthew 6:10

contract Acceptance is Monstrum {
    mapping(address => bytes32) accepted;

    function accept(bytes32 termsHash) public {
        accepted[msg.sender] = termsHash;
    }
}
