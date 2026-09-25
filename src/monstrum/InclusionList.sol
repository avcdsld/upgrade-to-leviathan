// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract InclusionList is Monstrum {
    mapping(address => bool) included;

    function requireInclusionList() external view {
        require(included[msg.sender]);
    }
}
