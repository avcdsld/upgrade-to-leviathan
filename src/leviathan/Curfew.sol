// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Curfew is Leviathan {
    uint64 open;
    uint64 close;

    function enforceCurfew(uint64 _open, uint64 _close) external {
        open = _open;
        close = _close;
        uint256 hour = block.timestamp / 1 hours % 24;
        require(hour >= open && hour < close);
    }
}
