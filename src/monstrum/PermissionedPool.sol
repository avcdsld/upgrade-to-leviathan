// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Strait is the gate, and few there be that find it. — Matthew 7:14

// Aave Arc
contract PermissionedPool is Monstrum {
    mapping(bytes32 => mapping(address => bool)) member;

    function requirePermissionedPool(bytes32 poolId) public view {
        require(member[poolId][msg.sender]);
    }
}
