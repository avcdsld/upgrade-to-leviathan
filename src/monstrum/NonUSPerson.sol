// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I was a stranger, and ye took me not in. — Matthew 25:43

contract NonUSPerson is Monstrum {
    mapping(address => bytes2) country;

    function requireNotUSPerson() public view {
        require(country[msg.sender] != bytes2("US"));
    }
}
