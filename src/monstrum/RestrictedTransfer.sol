// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Hitherto shalt thou come, but no further. — Job 38:11

// ERC-1404
contract RestrictedTransfer is Monstrum {
    function detectTransferRestriction(address from, address to, uint256 value) public view returns (uint8) {
        return 0;
    }

    function messageForTransferRestriction(uint8 restrictionCode) public pure returns (string memory) {
        return "SUCCESS";
    }
}
