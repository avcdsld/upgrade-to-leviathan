// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Finalization is Leviathan {
    bool finalized;

    function finalize() external {
        finalized = true;
    }
}
