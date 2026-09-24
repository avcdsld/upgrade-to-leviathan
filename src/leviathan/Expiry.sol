// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Expiry is Leviathan {
    mapping(address => uint256) validUntil;

    function requireUnexpired() external view {
        require(block.timestamp < validUntil[msg.sender]);
    }
}
