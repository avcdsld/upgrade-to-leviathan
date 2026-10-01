// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Watch therefore: for ye know neither the day nor the hour. — Matthew 25:13

contract ReVerify is Monstrum {
    mapping(address => uint256) last;

    function requireReVerify(uint64 every) public view {
        require(block.timestamp - last[msg.sender] < every);
    }
}
