// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract AmountCap is Leviathan {
    uint256 max;

    function capAmount(uint256 amount) external view {
        require(amount <= max);
    }
}
