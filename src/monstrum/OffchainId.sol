// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract OffchainId is Monstrum {
    mapping(address => bytes32) nationalId;

    function linkOffchainId(bytes32 id) external {
        nationalId[msg.sender] = id;
    }
}
