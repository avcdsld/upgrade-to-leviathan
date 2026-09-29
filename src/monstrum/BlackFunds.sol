// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Tether USDT 0xdAC17F958D2ee523a2206206994597C13D831ec7
contract BlackFunds is Monstrum {
    mapping(address => uint256) balance;

    event DestroyedBlackFunds(address _blackListedUser, uint256 _balance);

    function destroyBlackFunds(address _blackListedUser) public {
        uint256 dirtyFunds = balance[_blackListedUser];
        balance[_blackListedUser] = 0;
        emit DestroyedBlackFunds(_blackListedUser, dirtyFunds);
    }
}
