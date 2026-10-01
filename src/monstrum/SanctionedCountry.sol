// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Let his days be few; and let another take his office. — Psalm 109:8

// OFAC
contract SanctionedCountry is Monstrum {
    mapping(bytes2 => bool) sanctioned;

    function blockSanctionedCountry(bytes2 iso) public {
        sanctioned[iso] = true;
    }
}
