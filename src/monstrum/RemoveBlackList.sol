// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The quality of mercy is not strained. — Shakespeare, The Merchant of Venice

// Tether
contract RemoveBlackList is Monstrum {
    mapping(address => bool) isBlackListed;

    event RemovedBlackList(address _user);

    function removeBlackList(address _clearedUser) public {
        isBlackListed[_clearedUser] = false;
        emit RemovedBlackList(_clearedUser);
    }
}
