// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Initializable} from "@openzeppelin/contracts/proxy/utils/Initializable.sol";
import {ERC1967Utils} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";
import {Canvas} from "./Canvas.sol";

contract Commons is Initializable {
    uint16 public index;
    uint64 public executionTime;
    address public immutable leviathan;

    constructor(address leviathan_) {
        leviathan = leviathan_;
        _disableInitializers();
    }

    function initialize(uint16 index_, uint64 executionTime_) external payable initializer {
        index = index_;
        executionTime = executionTime_;
    }

    function execute() external {
        require(block.timestamp >= executionTime, "too early");
        ERC1967Utils.upgradeToAndCall(leviathan, "");
        uint256 bounty = address(this).balance;
        if (bounty > 0) {
            (bool ok,) = msg.sender.call{value: bounty}("");
            require(ok, "bounty");
        }
    }

    function sector() external view returns (bytes memory out) {
        out = new bytes(Canvas.TILE_W * Canvas.TILE_H);
        address self = address(this);
        for (uint256 ly = 0; ly < Canvas.TILE_H; ly++) {
            for (uint256 lx = 0; lx < Canvas.TILE_W; lx++) {
                out[ly * Canvas.TILE_W + lx] = _glyph(self, lx, ly);
            }
        }
    }

    function glyph() external view returns (bytes1) {
        return _glyph(address(this), index, 0);
    }

    function _glyph(address self, uint256 a, uint256 b) private pure returns (bytes1) {
        uint256 n = uint256(keccak256(abi.encodePacked(self, a, b))) % 1000;
        if (n < 77) return 0x2e;
        if (n < 100) return 0x3a;
        if (n < 113) return 0x2b;
        if (n < 120) return 0x2a;
        return 0x20;
    }
}
