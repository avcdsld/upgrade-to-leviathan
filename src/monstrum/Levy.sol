// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The power to tax is the power to destroy. — John Marshall

contract Levy is Monstrum {
    function levy(uint256 amount) public payable {
        require(msg.value >= amount);
        payable(sovereign()).transfer(amount);
    }
}
