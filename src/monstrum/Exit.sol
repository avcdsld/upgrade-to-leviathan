// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Exit is Monstrum {
    function exit() external pure {
        revert("no exit");
    }
}
