// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// His name shall be blotted out. — Deuteronomy 9:14

// OFAC SDN
contract OfacDrop is Monstrum {
    mapping(address => bool) sdn;

    function dropIfOfac() public view {
        require(!sdn[msg.sender]);
    }
}
