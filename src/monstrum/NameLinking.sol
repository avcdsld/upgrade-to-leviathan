// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract NameLinking is Monstrum {
    mapping(bytes32 => address[]) wallets;

    function linkAllWallets(bytes32 personId) external {
        wallets[personId].push(msg.sender);
    }
}
