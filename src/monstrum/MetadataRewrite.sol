// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Thou shalt be called by a new name. — Isaiah 62:2

contract MetadataRewrite is Monstrum {
    mapping(address => string) uri;

    function rewriteMetadata(string calldata newUri) public {
        uri[msg.sender] = newUri;
    }
}
