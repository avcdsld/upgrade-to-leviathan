// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Let my people go. — Exodus 5:1

// ERC-3643
contract CanTransfer is Monstrum {
    mapping(address => bool) frozen;

    function canTransfer(address _from, address _to, uint256 _amount) public view returns (bool) {
        return !frozen[_from];
    }
}
