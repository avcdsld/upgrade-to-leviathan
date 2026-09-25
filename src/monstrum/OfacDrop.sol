// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract OfacDrop is Monstrum {
    mapping(address => bool) sanctioned;

    function dropIfOfac(bytes calldata) external view {
        require(!sanctioned[msg.sender]);
    }
}
