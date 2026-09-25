// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Kyc is Monstrum {
    mapping(address => bool) verified;

    function requireKyc() external view {
        require(verified[msg.sender]);
    }
}
