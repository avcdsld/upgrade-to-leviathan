// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract WalletTag is Leviathan {
    mapping(address => bytes32) tag;

    function tagWallet(address who, bytes32 label) external {
        tag[who] = label;
    }
}
