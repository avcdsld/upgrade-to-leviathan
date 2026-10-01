// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Here is wisdom: it is the number of a man. — Revelation 13:18

contract GovId is Monstrum {
    mapping(address => bytes32) did;

    function requireGovId() public view {
        require(did[msg.sender] != 0);
    }
}
