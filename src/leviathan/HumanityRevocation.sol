// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract HumanityRevocation is Leviathan {
    mapping(uint256 => bool) revoked;

    function revokeHumanity(uint256 nullifier) external {
        revoked[nullifier] = true;
    }
}
