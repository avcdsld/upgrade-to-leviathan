// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Disclaimer is Monstrum {
    mapping(address => bool) acknowledged;

    function requireDisclaimer() external view {
        require(acknowledged[msg.sender]);
    }
}
