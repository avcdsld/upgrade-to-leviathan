// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The letter killeth, but the spirit giveth life. — 2 Corinthians 3:6

contract ValidTerms is Monstrum {
    mapping(uint256 => bool) valid;

    function setValidTerms(uint256[] calldata indexes) public {
        for (uint256 i = 0; i < indexes.length; i++) {
            valid[indexes[i]] = true;
        }
    }
}
