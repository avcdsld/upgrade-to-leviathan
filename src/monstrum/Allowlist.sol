// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Allowlist is Monstrum {
    mapping(address => bool) allowed;

    function requireAllowlisted() external view {
        require(allowed[msg.sender]);
    }
}
