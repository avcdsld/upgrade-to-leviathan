// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Jurisdiction is Leviathan {
    mapping(address => bool) allowed;

    function requireAllowedJurisdiction() external view {
        require(allowed[msg.sender]);
    }
}
