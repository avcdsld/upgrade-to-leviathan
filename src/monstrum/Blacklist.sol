// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Tether USDT 0xdAC17F958D2ee523a2206206994597C13D831ec7
contract Blacklist is Monstrum {
    mapping(address => bool) isBlackListed;

    event AddedBlackList(address _user);

    function addBlackList(address _evilUser) public {
        isBlackListed[_evilUser] = true;
        emit AddedBlackList(_evilUser);
    }
}
