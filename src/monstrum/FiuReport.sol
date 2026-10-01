// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// There is nothing covered, that shall not be revealed. — Matthew 10:26

contract FiuReport is Monstrum {
    event Reported(address who, uint256 amount);

    function reportToFIU(address who, uint256 amount) public {
        emit Reported(who, amount);
    }
}
