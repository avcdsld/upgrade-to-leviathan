// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Withholding is Leviathan {
    function withholdTax(uint256 bps) external payable returns (uint256) {
        return msg.value * bps / 10000;
    }
}
