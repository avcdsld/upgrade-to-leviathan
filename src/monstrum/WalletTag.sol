// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I will write upon him my new name. — Revelation 3:12

contract WalletTag is Monstrum {
    mapping(address => bytes32) tag;

    function tagWallet(address who, bytes32 label) public {
        tag[who] = label;
    }
}
