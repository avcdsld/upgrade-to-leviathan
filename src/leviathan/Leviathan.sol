// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Citizen.sol";
import "../Constellation.sol";

abstract contract Leviathan {
    function glyphs() external view returns (bytes memory) {
        bytes32[2] memory body = Citizen(payable(address(this))).body();
        return Constellation.glyphs(uint256(body[0]), uint256(body[1]));
    }
}
