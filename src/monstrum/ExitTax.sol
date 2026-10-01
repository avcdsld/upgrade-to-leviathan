// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Nothing is certain but death and taxes. — Benjamin Franklin

contract ExitTax is Monstrum {
    function exitTax(uint256 amount, uint256 bps) public pure returns (uint256) {
        return amount * bps / 10000;
    }
}
