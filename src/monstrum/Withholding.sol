// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Withholding is Monstrum {
    function withholdTax(uint256 amount, uint256 bps) public pure returns (uint256) {
        return amount * bps / 10000;
    }
}
