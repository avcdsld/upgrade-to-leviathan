// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Freeze is Monstrum {
    mapping(address => bool) frozen;

    function freeze(address who) external {
        frozen[who] = true;
    }
}
