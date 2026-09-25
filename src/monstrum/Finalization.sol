// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Finalization is Monstrum {
    bool finalized;

    function finalize() external {
        finalized = true;
    }
}
