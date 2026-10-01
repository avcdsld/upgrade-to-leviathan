// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// This night thy soul shall be required of thee. — Luke 12:20

contract LicenseSuspension is Monstrum {
    mapping(address => uint256) suspendedUntil;

    function suspendLicense(address who, uint64 until) public {
        suspendedUntil[who] = until;
    }
}
