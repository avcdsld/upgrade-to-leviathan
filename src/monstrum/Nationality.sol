// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Nationality is Monstrum {
    mapping(address => bytes2) nationality;

    function requireNationality() external view {
        require(nationality[msg.sender] != bytes2(0));
    }
}
