// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// that Mortall God, to which we owe our peace and defence. — Hobbes, Leviathan

// OpenZeppelin
contract Pause is Monstrum {
    event Paused(address account);

    function pause() public {
        emit Paused(msg.sender);
    }
}
