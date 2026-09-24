// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract OperatorCensor is Leviathan {
    mapping(address => bool) filtered;

    function censorOperator(address operator) external {
        filtered[operator] = true;
    }
}
