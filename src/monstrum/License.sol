// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract License is Monstrum {
    mapping(address => bool) licensed;

    function requireLicense() external view {
        require(licensed[msg.sender]);
    }
}
