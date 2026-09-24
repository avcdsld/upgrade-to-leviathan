// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract LicenseRenewal is Leviathan {
    mapping(address => uint256) validUntil;

    function renewLicense(address who, uint64 every) external {
        validUntil[who] = block.timestamp + every;
    }
}
