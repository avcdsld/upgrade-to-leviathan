// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// In the mouth of two or three witnesses. — Deuteronomy 19:15

// ERC-3643
contract ClaimTopic is Monstrum {
    event ClaimTopicAdded(uint256 indexed claimTopic);

    function addClaimTopic(uint256 _claimTopic) public {
        emit ClaimTopicAdded(_claimTopic);
    }
}
