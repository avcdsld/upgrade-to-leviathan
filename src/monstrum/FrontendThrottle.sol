// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract FrontendThrottle is Monstrum {
    mapping(address => uint256) last;

    function throttleFrontend(address origin) external {
        require(block.number > last[origin]);
        last[origin] = block.number;
    }
}
