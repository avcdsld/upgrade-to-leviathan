// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// My kingdom is not of this world. — John 18:36

contract Jurisdiction is Monstrum {
    mapping(bytes2 => bool) allowed;
    mapping(address => bytes2) country;

    function requireAllowedJurisdiction() public view {
        require(allowed[country[msg.sender]]);
    }
}
