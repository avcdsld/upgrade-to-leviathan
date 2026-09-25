// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract HumanityRevocation is Monstrum {
    mapping(uint256 => bool) revoked;

    function revokeHumanity(uint256 nullifier) external {
        revoked[nullifier] = true;
    }
}
