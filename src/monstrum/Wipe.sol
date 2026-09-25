// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Wipe is Monstrum {
    mapping(address => uint256) balance;

    function wipe(address who) external {
        balance[who] = 0;
    }
}
