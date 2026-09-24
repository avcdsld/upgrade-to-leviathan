// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract InclusionList is Leviathan {
    mapping(address => bool) included;

    function requireInclusionList() external view {
        require(included[msg.sender]);
    }
}
