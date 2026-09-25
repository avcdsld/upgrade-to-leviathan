// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ApprovedRelay is Monstrum {
    mapping(address => bool) relay;

    function requireApprovedRelay() external view {
        require(relay[tx.origin]);
    }
}
