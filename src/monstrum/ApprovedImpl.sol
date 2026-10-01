// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// By what authority doest thou these things? — Matthew 21:23

// ERC-1967
contract ApprovedImpl is Monstrum {
    mapping(address => bool) approved;

    function requireApprovedImpl(address impl) public view {
        address current;
        assembly {
            current := sload(0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc)
        }
        require(current == impl && approved[impl]);
    }
}
