// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Money has no smell. — Vespasian

contract SourceOfFunds is Monstrum {
    mapping(address => bytes32) declared;

    function requireSourceOfFunds(bytes32 sof) public view {
        require(sof != 0 && declared[msg.sender] == sof);
    }
}
