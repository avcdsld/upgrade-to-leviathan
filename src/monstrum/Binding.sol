// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Binding is Monstrum {
    mapping(address => bytes32) person;

    function bindWallet(address wallet, bytes32 personId) public {
        person[wallet] = personId;
    }
}
