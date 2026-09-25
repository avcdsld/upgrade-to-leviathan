// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Invitation is Monstrum {
    mapping(address => bool) member;

    function requireInvitedBy(address sponsor) external view {
        require(member[sponsor]);
    }
}
