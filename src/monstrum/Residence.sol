// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Residence is Monstrum {
    mapping(address => string) residence;

    function requireResidence() external view {
        require(bytes(residence[msg.sender]).length != 0);
    }
}
