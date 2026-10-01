// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// I am the door: by me if any man enter in, he shall be saved. — John 10:9

// Circle
contract AllowlistGrant is Monstrum {
    mapping(address => bool) allowed;

    function allowlist(address who) public {
        allowed[who] = true;
    }
}
