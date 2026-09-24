// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Kyc is Leviathan {
    mapping(address => bool) verified;

    function requireKyc() external view {
        require(verified[msg.sender]);
    }
}
