// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract OperatorCensor is Monstrum {
    mapping(address => bool) filtered;

    function censorOperator(address operator) external {
        filtered[operator] = true;
    }
}
