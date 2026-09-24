// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract BlacklistCheck is Leviathan {
    mapping(address => bool) blacklisted;

    function requireNotBlacklisted() external view {
        require(!blacklisted[msg.sender]);
    }
}
