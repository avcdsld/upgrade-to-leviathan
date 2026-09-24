// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Allowlist is Leviathan {
    mapping(address => bool) allowed;

    function requireAllowlisted() external view {
        require(allowed[msg.sender]);
    }
}
