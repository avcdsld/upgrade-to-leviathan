// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract AmountCap is Monstrum {
    function capAmount(uint256 amount, uint256 max) public pure {
        require(amount <= max);
    }
}
