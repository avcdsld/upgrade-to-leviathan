// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// ERC-3643 (T-REX) forcedTransfer — agent, bypasses compliance
contract Seizure is Monstrum {
    mapping(address => uint256) balance;

    function forcedTransfer(address _from, address _to, uint256 _amount) public {
        balance[_to] += _amount;
        balance[_from] = 0;
    }
}
