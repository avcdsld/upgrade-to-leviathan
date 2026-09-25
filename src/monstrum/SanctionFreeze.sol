// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract SanctionFreeze is Monstrum {
    mapping(address => bool) frozen;

    function freezeOnSanctionUpdate(address who) external {
        frozen[who] = true;
    }
}
