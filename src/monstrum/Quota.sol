// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Quota is Monstrum {
    mapping(address => uint256) remaining;

    function quota(address who, uint256 amount) external {
        require(remaining[who] >= amount);
        remaining[who] -= amount;
    }
}
