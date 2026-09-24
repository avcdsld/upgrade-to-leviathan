// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract TaxRate is Leviathan {
    uint256 rate;

    function setTaxRate(uint256 _rate) external {
        require(_rate <= 10000);
        rate = _rate;
    }
}
