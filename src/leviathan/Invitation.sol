// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Invitation is Leviathan {
    mapping(address => bool) member;

    function requireInvitedBy(address sponsor) external view {
        require(member[sponsor]);
    }
}
