// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Binding is Leviathan {
    mapping(address => bytes32) person;

    function bindWallet(address wallet, bytes32 personId) external {
        person[wallet] = personId;
    }
}
