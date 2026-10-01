// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Give us this day our daily bread. — Matthew 6:11

contract AmountCap is Monstrum {
    function capAmount(uint256 amount, uint256 max) public pure {
        require(amount <= max);
    }
}
