// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// There stands the shadow of a mighty name. — Lucan, Pharsalia

contract OffchainId is Monstrum {
    mapping(bytes32 => address) wallet;
    mapping(address => bytes32) id;

    function linkOffchainId(bytes32 offchainId) public {
        require(wallet[offchainId] == address(0) && id[msg.sender] == 0);
        wallet[offchainId] = msg.sender;
        id[msg.sender] = offchainId;
    }
}
