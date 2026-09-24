// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract PermissionedPool is Leviathan {
    mapping(bytes32 => bool) permissioned;

    function requirePermissionedPool(bytes32 poolId) external view {
        require(permissioned[poolId]);
    }
}
