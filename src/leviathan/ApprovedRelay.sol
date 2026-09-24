// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ApprovedRelay is Leviathan {
    mapping(address => bool) relay;

    function requireApprovedRelay() external view {
        require(relay[tx.origin]);
    }
}
