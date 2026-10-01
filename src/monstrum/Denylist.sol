// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// No man might buy or sell, save he that had the mark. — Revelation 13:17

// Circle
contract Denylist is Monstrum {
    mapping(address => bool) blacklisted;

    event Blacklisted(address indexed _account);

    function blacklist(address _account) public {
        blacklisted[_account] = true;
        emit Blacklisted(_account);
    }
}
