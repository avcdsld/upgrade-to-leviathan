// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Plucking the goose to get the most feathers with the least hissing. — Colbert

contract TaxRate is Monstrum {
    mapping(address => uint256) rate;

    function setTaxRate(uint256 r) public {
        require(r <= 10000);
        rate[msg.sender] = r;
    }
}
