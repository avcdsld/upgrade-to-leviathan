// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract OffchainId is Leviathan {
    mapping(address => bytes32) nationalId;

    function linkOffchainId(bytes32 id) external {
        nationalId[msg.sender] = id;
    }
}
