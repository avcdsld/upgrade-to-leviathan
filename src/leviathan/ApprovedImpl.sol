// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ApprovedImpl is Leviathan {
    mapping(address => bool) approved;

    function requireApprovedImpl(address impl) external view {
        require(approved[impl]);
    }
}
