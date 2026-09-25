// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ValidTerms is Monstrum {
    mapping(uint256 => bool) valid;

    function setValidTerms(uint256[] calldata indexes) external {
        for (uint256 i = 0; i < indexes.length; i++) {
            valid[indexes[i]] = true;
        }
    }
}
