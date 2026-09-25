// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract FiuReport is Monstrum {
    event Reported(address who, uint256 amount);

    function reportToFIU(address who, uint256 amount) external {
        emit Reported(who, amount);
    }
}
