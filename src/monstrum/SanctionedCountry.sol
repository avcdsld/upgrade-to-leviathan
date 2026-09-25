// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract SanctionedCountry is Monstrum {
    mapping(bytes2 => bool) restricted;

    function blockSanctionedCountry(bytes2 iso) external {
        restricted[iso] = true;
    }
}
