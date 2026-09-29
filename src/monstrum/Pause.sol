// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// USDC / OpenZeppelin Pausable
contract Pause is Monstrum {
    event Paused(address account);

    function pause() public {
        emit Paused(msg.sender);
    }
}
