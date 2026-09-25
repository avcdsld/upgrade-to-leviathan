// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ParticipantCap is Monstrum {
    uint256 count;
    uint256 max;

    function capParticipants(uint256 _max) external {
        max = _max;
        require(count < max);
    }
}
