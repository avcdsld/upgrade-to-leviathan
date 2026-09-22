// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";
import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";
import {Canvas} from "./Canvas.sol";

interface ISector {
    function sector() external view returns (bytes memory);
}

interface IBody {
    function citizenCount() external view returns (uint256);
    function citizens(uint256) external view returns (address);
}

contract Renderer {
    IBody public immutable body;

    constructor(address body_) {
        body = IBody(body_);
    }

    function render() public view returns (string memory) {
        bytes memory grid = _canvas();
        uint256 stride = Canvas.WIDTH + 1;
        bytes memory out = new bytes(Canvas.HEIGHT * stride);
        for (uint256 y = 0; y < Canvas.HEIGHT; y++) {
            for (uint256 x = 0; x < Canvas.WIDTH; x++) {
                out[y * stride + x] = grid[y * Canvas.WIDTH + x];
            }
            out[y * stride + Canvas.WIDTH] = 0x0a;
        }
        return string(out);
    }

    function image() public view returns (string memory) {
        bytes memory grid = _canvas();
        string memory rows = "";
        for (uint256 y = 0; y < Canvas.HEIGHT; y++) {
            bytes memory line = new bytes(Canvas.WIDTH);
            for (uint256 x = 0; x < Canvas.WIDTH; x++) {
                line[x] = grid[y * Canvas.WIDTH + x];
            }
            rows = string.concat(rows, "<tspan x='0' dy='1em'>", string(line), "</tspan>");
        }
        string memory svg = string.concat(
            "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 ",
            Strings.toString(Canvas.WIDTH * 6),
            " ",
            Strings.toString(Canvas.HEIGHT * 10),
            "' preserveAspectRatio='xMidYMid meet'>",
            "<rect width='100%' height='100%' fill='#000'/>",
            "<text x='0' y='0' font-family='monospace' font-size='10' fill='#f4f4f4' xml:space='preserve'>",
            rows,
            "</text></svg>"
        );
        return string.concat("data:image/svg+xml;base64,", Base64.encode(bytes(svg)));
    }

    function tokenURI() external view returns (string memory) {
        string memory json = string.concat(
            '{"name":"upgradeTo(Leviathan)",',
            '"description":"One hundred Citizens, each its own proxy, upgrading one by one into the single body. The image is never stored, only read from where they point.",',
            '"image":"',
            image(),
            '"}'
        );
        return string.concat("data:application/json;base64,", Base64.encode(bytes(json)));
    }

    function _canvas() internal view returns (bytes memory grid) {
        grid = new bytes(Canvas.WIDTH * Canvas.HEIGHT);
        for (uint256 i = 0; i < grid.length; i++) {
            grid[i] = 0x20;
        }
        uint256 n = body.citizenCount();
        for (uint256 id = 0; id < n; id++) {
            bytes memory sec = ISector(body.citizens(id)).sector();
            (uint256 x0, uint256 y0) = Canvas.origin(id);
            for (uint256 ly = 0; ly < Canvas.TILE_H; ly++) {
                uint256 rowStart = (y0 + ly) * Canvas.WIDTH + x0;
                uint256 src = ly * Canvas.TILE_W;
                for (uint256 lx = 0; lx < Canvas.TILE_W; lx++) {
                    grid[rowStart + lx] = sec[src + lx];
                }
            }
        }
    }
}
