// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// His days are as grass; the wind passeth over it, and it is gone. — Psalm 103:15

contract Expiry is Monstrum {
    mapping(address => uint256) validUntil;

    function requireUnexpired() public view {
        require(block.timestamp < validUntil[msg.sender]);
    }
}
