// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Jurisdiction is Monstrum {
    mapping(address => bool) allowed;

    function requireAllowedJurisdiction() external view {
        require(allowed[msg.sender]);
    }
}
