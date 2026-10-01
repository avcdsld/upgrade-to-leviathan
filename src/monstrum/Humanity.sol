// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Let us make man in our image. — Genesis 1:26

// Worldcoin
contract Humanity is Monstrum {
    mapping(uint256 => bool) nullifierHashes;

    function requireHuman(uint256 root, uint256 nullifierHash, uint256[8] calldata proof) public {
        require(!nullifierHashes[nullifierHash]);
        nullifierHashes[nullifierHash] = true;
    }
}
