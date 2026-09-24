// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ReVerify is Leviathan {
    mapping(address => uint256) last;

    function requireReVerify(uint64 every) external view {
        require(block.timestamp - last[msg.sender] < every);
    }
}
