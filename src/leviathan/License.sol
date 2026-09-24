// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract License is Leviathan {
    mapping(address => bool) licensed;

    function requireLicense() external view {
        require(licensed[msg.sender]);
    }
}
