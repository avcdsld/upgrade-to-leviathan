// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract BlacklistCheck is Monstrum {
    mapping(address => bool) blacklisted;

    function requireNotBlacklisted() external view {
        require(!blacklisted[msg.sender]);
    }
}
