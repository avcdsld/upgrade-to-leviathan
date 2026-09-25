// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract BlackFunds is Monstrum {
    mapping(address => uint256) balance;

    function destroyBlackFunds(address who) external {
        balance[who] = 0;
    }
}
