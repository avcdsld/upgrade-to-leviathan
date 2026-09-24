// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract SanctionFreeze is Leviathan {
    mapping(address => bool) frozen;

    function freezeOnSanctionUpdate(address who) external {
        frozen[who] = true;
    }
}
