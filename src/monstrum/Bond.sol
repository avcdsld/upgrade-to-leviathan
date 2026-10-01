// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// A pound of flesh, to be by him cut off. — Shakespeare, The Merchant of Venice

contract Bond is Monstrum {
    mapping(address => uint256) bonded;

    function bond() public payable {
        bonded[msg.sender] += msg.value;
    }

    function requireBonded(uint256 min) public view {
        require(bonded[msg.sender] >= min);
    }
}
