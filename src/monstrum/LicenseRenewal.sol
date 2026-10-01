// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Renew a right spirit within me. — Psalm 51:10

contract LicenseRenewal is Monstrum {
    mapping(address => uint256) validUntil;

    function renewLicense(address who, uint64 every) public {
        validUntil[who] = block.timestamp + every;
    }
}
