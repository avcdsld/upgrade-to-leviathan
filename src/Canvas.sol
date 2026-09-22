// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

library Canvas {
    uint256 internal constant WIDTH = 140;
    uint256 internal constant HEIGHT = 90;
    uint256 internal constant COLS = 10;
    uint256 internal constant ROWS = 10;
    uint256 internal constant TILE_W = 14;
    uint256 internal constant TILE_H = 9;

    function origin(uint256 index) internal pure returns (uint256 x0, uint256 y0) {
        x0 = (index % COLS) * TILE_W;
        y0 = (index / COLS) * TILE_H;
    }
}
