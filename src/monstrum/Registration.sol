// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Registration is Monstrum {
    mapping(address => bool) registered;

    function register(bytes calldata license) external {
        require(license.length != 0);
        registered[msg.sender] = true;
    }
}
