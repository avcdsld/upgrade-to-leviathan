// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract OnlySovereign is Monstrum {
    address sovereign;

    function onlySovereign() external view {
        require(msg.sender == sovereign);
    }
}
