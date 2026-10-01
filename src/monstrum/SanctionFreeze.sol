// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Let the extortioner catch all that he hath. — Psalm 109:11

contract SanctionFreeze is Monstrum {
    mapping(address => bool) frozen;

    function freezeOnSanctionUpdate(address who) public {
        frozen[who] = true;
    }
}
