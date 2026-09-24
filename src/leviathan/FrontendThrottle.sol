// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract FrontendThrottle is Leviathan {
    mapping(address => uint256) last;

    function throttleFrontend(address origin) external {
        require(block.number > last[origin]);
        last[origin] = block.number;
    }
}
