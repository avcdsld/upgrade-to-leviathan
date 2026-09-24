// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract NameLinking is Leviathan {
    mapping(bytes32 => address[]) wallets;

    function linkAllWallets(bytes32 personId) external {
        wallets[personId].push(msg.sender);
    }
}
