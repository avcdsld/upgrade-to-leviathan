// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Accreditation is Monstrum {
    mapping(address => bool) accredited;

    function requireAccredited() external view {
        require(accredited[msg.sender]);
    }
}
