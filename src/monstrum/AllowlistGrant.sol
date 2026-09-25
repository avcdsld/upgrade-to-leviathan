// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract AllowlistGrant is Monstrum {
    mapping(address => bool) allowed;

    function allowlist(address who) external {
        allowed[who] = true;
    }
}
