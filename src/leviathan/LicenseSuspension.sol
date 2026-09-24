// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract LicenseSuspension is Leviathan {
    mapping(address => bool) licensed;

    function suspendLicense(address who) external {
        licensed[who] = false;
    }
}
