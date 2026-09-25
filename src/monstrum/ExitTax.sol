// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ExitTax is Monstrum {
    function exitTax(uint256 bps) external payable returns (uint256) {
        return msg.value * bps / 10000;
    }
}
