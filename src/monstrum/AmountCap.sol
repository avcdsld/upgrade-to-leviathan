// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract AmountCap is Monstrum {
    uint256 max;

    function capAmount(uint256 amount) external view {
        require(amount <= max);
    }
}
