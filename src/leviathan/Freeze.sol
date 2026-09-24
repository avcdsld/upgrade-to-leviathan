// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Freeze is Leviathan {
    mapping(address => bool) frozen;

    function freeze(address who) external {
        frozen[who] = true;
    }
}
