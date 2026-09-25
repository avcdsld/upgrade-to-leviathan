// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract GlobalUpgrade is Monstrum {
    address implementation;

    function upgradeAll(address impl) external {
        implementation = impl;
    }
}
