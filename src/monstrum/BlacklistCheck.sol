// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Am I my brother's keeper? — Genesis 4:9

contract BlacklistCheck is Monstrum {
    mapping(address => bool) blacklisted;

    function requireNotBlacklisted() public view {
        require(!blacklisted[msg.sender]);
    }
}
