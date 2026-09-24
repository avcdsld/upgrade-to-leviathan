// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract OnlySovereign is Leviathan {
    address sovereign;

    function onlySovereign() external view {
        require(msg.sender == sovereign);
    }
}
