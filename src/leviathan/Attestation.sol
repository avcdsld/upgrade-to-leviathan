// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Attestation is Leviathan {
    mapping(address => bool) attested;

    function attestIdentity(address who) external {
        attested[who] = true;
    }
}
