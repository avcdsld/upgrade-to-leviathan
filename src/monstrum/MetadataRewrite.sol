// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract MetadataRewrite is Monstrum {
    string uri;

    function rewriteMetadata(string calldata newUri) external {
        uri = newUri;
    }
}
