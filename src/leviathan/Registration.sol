// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Registration is Leviathan {
    mapping(address => bool) registered;

    function register(bytes calldata license) external {
        require(license.length != 0);
        registered[msg.sender] = true;
    }
}
