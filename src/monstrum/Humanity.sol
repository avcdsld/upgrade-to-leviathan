// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Humanity is Monstrum {
    mapping(uint256 => bool) used;

    function requireHuman(uint256 nullifier, bytes calldata proof) external {
        require(proof.length != 0);
        require(!used[nullifier]);
        used[nullifier] = true;
    }
}
