// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// There was no room for them in the inn. — Luke 2:7

contract ParticipantCap is Monstrum {
    function capParticipants(uint256 count, uint256 max) public pure {
        require(count < max);
    }
}
