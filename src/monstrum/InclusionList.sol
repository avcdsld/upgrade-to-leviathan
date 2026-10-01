// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Many are called, but few are chosen. — Matthew 22:14

contract InclusionList is Monstrum {
    mapping(address => bool) included;

    function requireInclusionList() public view {
        require(included[msg.sender]);
    }
}
