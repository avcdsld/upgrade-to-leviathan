// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract OfacDrop is Leviathan {
    mapping(address => bool) sanctioned;

    function dropIfOfac(bytes calldata) external view {
        require(!sanctioned[msg.sender]);
    }
}
