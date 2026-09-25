// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Blacklist is Monstrum {
    mapping(address => bool) blacklisted;

    function addBlackList(address who) external {
        blacklisted[who] = true;
    }
}
