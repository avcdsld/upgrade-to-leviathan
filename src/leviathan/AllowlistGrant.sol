// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract AllowlistGrant is Leviathan {
    mapping(address => bool) allowed;

    function allowlist(address who) external {
        allowed[who] = true;
    }
}
