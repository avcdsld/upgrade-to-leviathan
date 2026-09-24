// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract MetadataRewrite is Leviathan {
    string uri;

    function rewriteMetadata(string calldata newUri) external {
        uri = newUri;
    }
}
