// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// To him that hath shall be given. — Matthew 25:29

// Reg D
contract Accreditation is Monstrum {
    mapping(address => bool) accredited;

    function requireAccredited() public view {
        require(accredited[msg.sender]);
    }
}
