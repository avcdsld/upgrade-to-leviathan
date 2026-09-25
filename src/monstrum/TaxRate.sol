// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract TaxRate is Monstrum {
    uint256 rate;

    function setTaxRate(uint256 _rate) external {
        require(_rate <= 10000);
        rate = _rate;
    }
}
