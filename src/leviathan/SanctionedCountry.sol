// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract SanctionedCountry is Leviathan {
    mapping(bytes2 => bool) restricted;

    function blockSanctionedCountry(bytes2 iso) external {
        restricted[iso] = true;
    }
}
