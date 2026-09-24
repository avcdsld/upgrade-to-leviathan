// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Disclaimer is Leviathan {
    mapping(address => bool) acknowledged;

    function requireDisclaimer() external view {
        require(acknowledged[msg.sender]);
    }
}
