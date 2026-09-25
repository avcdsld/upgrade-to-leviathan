// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract SourceOfFunds is Monstrum {
    function requireSourceOfFunds(bytes32 sof) external pure {
        require(sof != bytes32(0));
    }
}
