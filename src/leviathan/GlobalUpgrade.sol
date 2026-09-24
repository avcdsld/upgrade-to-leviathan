// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract GlobalUpgrade is Leviathan {
    address implementation;

    function upgradeAll(address impl) external {
        implementation = impl;
    }
}
