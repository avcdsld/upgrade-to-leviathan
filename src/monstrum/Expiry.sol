// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Expiry is Monstrum {
    mapping(address => uint256) validUntil;

    function requireUnexpired() external view {
        require(block.timestamp < validUntil[msg.sender]);
    }
}
