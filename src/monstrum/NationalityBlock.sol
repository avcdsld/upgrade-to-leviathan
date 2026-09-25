// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract NationalityBlock is Monstrum {
    mapping(bytes3 => bool) blocked;

    function blockByNationality(bytes3 iso) external {
        blocked[iso] = true;
    }
}
