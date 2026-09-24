// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract GovId is Leviathan {
    mapping(address => bytes32) id;

    function requireGovId() external view {
        require(id[msg.sender] != bytes32(0));
    }
}
