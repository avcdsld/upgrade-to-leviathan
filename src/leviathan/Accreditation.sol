// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Accreditation is Leviathan {
    mapping(address => bool) accredited;

    function requireAccredited() external view {
        require(accredited[msg.sender]);
    }
}
