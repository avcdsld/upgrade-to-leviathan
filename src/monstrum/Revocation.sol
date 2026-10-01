// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I never knew you: depart from me. — Matthew 7:23

contract Revocation is Monstrum {
    mapping(address => uint256) revokedAt;

    function revokeVerification(address who) public {
        revokedAt[who] = block.timestamp;
    }
}
