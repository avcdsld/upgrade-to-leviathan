// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Attestation is Monstrum {
    mapping(address => bool) attested;

    function attestIdentity(address who) external {
        attested[who] = true;
    }
}
