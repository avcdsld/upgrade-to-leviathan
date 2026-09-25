// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ApprovedImpl is Monstrum {
    mapping(address => bool) approved;

    function requireApprovedImpl(address impl) external view {
        require(approved[impl]);
    }
}
