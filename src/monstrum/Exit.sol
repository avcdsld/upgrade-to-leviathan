// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Exit is Monstrum {
    function exit() public pure {
        revert("no exit");
    }
}
