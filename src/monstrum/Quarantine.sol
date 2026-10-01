// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Unclean, unclean. — Leviticus 13:45

contract Quarantine is Monstrum {
    mapping(address => uint256) held;
    mapping(address => uint256) releaseAt;

    function quarantineInflow(address who, uint256 amount) public {
        held[who] += amount;
        releaseAt[who] = block.timestamp + 3 days;
    }
}
