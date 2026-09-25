// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract MetadataRewrite is Monstrum {
    mapping(address => string) uri;

    function rewriteMetadata(string calldata newUri) public {
        uri[msg.sender] = newUri;
    }
}
