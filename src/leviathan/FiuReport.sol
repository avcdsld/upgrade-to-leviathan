// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract FiuReport is Leviathan {
    event Reported(address who, uint256 amount);

    function reportToFIU(address who, uint256 amount) external {
        emit Reported(who, amount);
    }
}
