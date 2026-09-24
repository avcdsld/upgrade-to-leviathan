// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Exit is Leviathan {
    function exit() external pure {
        revert("no exit");
    }
}
