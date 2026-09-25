// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Curfew is Monstrum {
    function enforceCurfew(uint64 open, uint64 close) public view {
        uint256 hour = block.timestamp / 1 hours % 24;
        require(hour >= open && hour < close);
    }
}
