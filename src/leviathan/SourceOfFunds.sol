// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract SourceOfFunds is Leviathan {
    function requireSourceOfFunds(bytes32 sof) external pure {
        require(sof != bytes32(0));
    }
}
