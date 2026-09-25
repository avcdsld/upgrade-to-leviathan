// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ClaimTopic is Monstrum {
    mapping(uint256 => bool) required;

    function requireClaimTopic(uint256 topic) external {
        required[topic] = true;
    }
}
