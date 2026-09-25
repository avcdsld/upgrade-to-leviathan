// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Revocation is Monstrum {
    mapping(address => bool) verified;

    function revokeVerification(address who) public {
        verified[who] = false;
    }
}
