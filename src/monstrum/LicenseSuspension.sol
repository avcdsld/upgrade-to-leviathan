// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract LicenseSuspension is Monstrum {
    mapping(address => bool) licensed;

    function suspendLicense(address who) external {
        licensed[who] = false;
    }
}
