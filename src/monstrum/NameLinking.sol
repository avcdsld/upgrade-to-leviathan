// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I have called thee by thy name; thou art mine. — Isaiah 43:1

contract NameLinking is Monstrum {
    mapping(bytes32 => address[]) wallets;

    function linkAllWallets(bytes32 personId) public {
        wallets[personId].push(msg.sender);
    }
}
