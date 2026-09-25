// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract PermissionedPool is Monstrum {
    mapping(bytes32 => bool) permissioned;

    function requirePermissionedPool(bytes32 poolId) external view {
        require(permissioned[poolId]);
    }
}
