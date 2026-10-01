// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The stranger that cometh nigh shall be put to death. — Numbers 3:10

contract NationalityBlock is Monstrum {
    mapping(bytes3 => bool) blocked;

    function blockByNationality(bytes3 iso) public {
        blocked[iso] = true;
    }
}
