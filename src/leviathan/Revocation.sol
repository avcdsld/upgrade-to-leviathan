// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Revocation is Leviathan {
    mapping(address => bool) verified;

    function revokeVerification(address who) external {
        verified[who] = false;
    }
}
