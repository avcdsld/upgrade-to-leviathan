// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "./World.sol";
import "@openzeppelin/contracts/utils/Base64.sol";
import "@openzeppelin/contracts/utils/Strings.sol";

contract Renderer {
    World public world;

    uint256 constant WIDTH = 140;
    uint256 constant HEIGHT = 90;
    uint256 constant SIZE = 12600;

    string constant HEAD =
        "<!doctype html>\n"
        "<html>\n"
        "<head>\n"
        "<meta charset='utf-8'>\n"
        "<style>\n"
        "  html, body { margin: 0; height: 100%; background: #000; overflow: hidden }\n"
        "  svg { position: fixed; inset: 0; width: 100%; height: 100% }\n"
        "</style>\n"
        "</head>\n"
        "<body>\n"
        "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 840 900' preserveAspectRatio='xMidYMid meet'>\n"
        "  <rect width='100%' height='100%' fill='#000'/>\n"
        "  <text id='t' x='0' y='0' font-family='ui-monospace,monospace' font-size='10' fill='#f4f4f4' xml:space='preserve'></text>\n"
        "</svg>\n"
        "<script>\n"
        "const body = `";

    string constant TAIL =
        "`.split(String.fromCharCode(10));\n"
        "\n"
        "const GLYPHS = [32, 46, 45, 43, 35];\n"
        "const RANK = new Int8Array(128);\n"
        "RANK[46] = 1; RANK[45] = 2; RANK[43] = 3; RANK[35] = 4;\n"
        "\n"
        "const phase = new Float32Array(100);\n"
        "for (let i = 0; i < 100; i++) {\n"
        "  const s = Math.sin(i * 127.1) * 43758.5453;\n"
        "  phase[i] = (s - Math.floor(s)) * 6.2832;\n"
        "}\n"
        "\n"
        "const reveal = new Float32Array(100).fill(1);\n"
        "const grid = new Uint16Array(12600);\n"
        "\n"
        "const NS = 'http://www.w3.org/2000/svg';\n"
        "const text = document.getElementById('t');\n"
        "let xs = '0';\n"
        "for (let i = 1; i < 140; i++) xs += ' ' + (i * 6);\n"
        "const rows = [];\n"
        "for (let y = 0; y < 90; y++) {\n"
        "  const row = document.createElementNS(NS, 'tspan');\n"
        "  row.setAttribute('x', xs);\n"
        "  row.setAttribute('dy', '1em');\n"
        "  text.appendChild(row);\n"
        "  rows.push(row);\n"
        "}\n"
        "\n"
        "function bodyPos(i, j) { return (127 * (126 * i + j)) % 12600; }\n"
        "function hash(p) { const v = Math.sin(p * 12.9898 + 78.233) * 43758.5453; return v - Math.floor(v); }\n"
        "\n"
        "let clock = 0;\n"
        "function frame() {\n"
        "  clock += 0.016;\n"
        "  for (let i = 0; i < 100; i++) {\n"
        "    reveal[i] = 1 - 0.26 * (0.5 - 0.5 * Math.cos(clock * 0.5 + 0.5 * phase[i]));\n"
        "  }\n"
        "  grid.fill(32);\n"
        "  for (let i = 0; i < 100; i++) {\n"
        "    const dim = 1 - reveal[i];\n"
        "    for (let j = 0; j < 126; j++) {\n"
        "      const p = bodyPos(i, j);\n"
        "      const c = body[(p / 140) | 0].charCodeAt(p % 140);\n"
        "      const r = RANK[c];\n"
        "      if (r > 1 && dim > 0.02) {\n"
        "        const step = (dim * 5 * (0.3 + 1.2 * hash(p))) | 0;\n"
        "        grid[p] = GLYPHS[r - step > 1 ? r - step : 1];\n"
        "      } else if (c === 46) {\n"
        "        grid[p] = Math.sin(clock * 0.3 + hash(p) * 6.2832) > 0.9 ? 32 : 46;\n"
        "      } else {\n"
        "        grid[p] = c;\n"
        "      }\n"
        "    }\n"
        "  }\n"
        "  for (let y = 0; y < 90; y++) {\n"
        "    let s = '';\n"
        "    const o = y * 140;\n"
        "    for (let x = 0; x < 140; x++) s += String.fromCharCode(grid[o + x]);\n"
        "    rows[y].textContent = s;\n"
        "  }\n"
        "  requestAnimationFrame(frame);\n"
        "}\n"
        "requestAnimationFrame(frame);\n"
        "</script>\n"
        "</body>\n"
        "</html>";

    constructor(address w) {
        world = World(w);
    }

    function render() public view returns (string memory) {
        bytes memory grid = new bytes(SIZE);
        for (uint256 i = 0; i < SIZE; i++) {
            grid[i] = 0x20;
        }

        uint256 n = world.population();
        for (uint256 i = 0; i < n; i++) {
            try this.sketchOf(i) returns (bytes memory sk) {
                for (uint256 k = 0; k + 2 < sk.length; k += 3) {
                    uint256 p = (uint256(uint8(sk[k])) << 8) | uint8(sk[k + 1]);
                    if (p < SIZE) grid[p] = sk[k + 2];
                }
            } catch {}
        }

        uint256 stride = WIDTH + 1;
        bytes memory out = new bytes(HEIGHT * stride);
        for (uint256 y = 0; y < HEIGHT; y++) {
            for (uint256 x = 0; x < WIDTH; x++) {
                out[y * stride + x] = grid[y * WIDTH + x];
            }
            out[y * stride + WIDTH] = 0x0a;
        }
        return string(out);
    }

    function sketchOf(uint256 i) public view returns (bytes memory sk) {
        (bool ok, bytes memory ret) = world.citizens(i).staticcall(abi.encodeWithSignature("sketch()"));
        require(ok);
        sk = abi.decode(ret, (bytes));
    }

    function image() public view returns (string memory) {
        bytes memory canvas = bytes(render());
        uint256 stride = WIDTH + 1;
        string memory xs = "0";
        for (uint256 i = 1; i < WIDTH; i++) {
            xs = string.concat(xs, " ", Strings.toString(i * 6));
        }
        string memory rows = "";
        for (uint256 y = 0; y < HEIGHT; y++) {
            bytes memory line = new bytes(WIDTH);
            for (uint256 x = 0; x < WIDTH; x++) {
                line[x] = canvas[y * stride + x];
            }
            rows = string.concat(rows, "<tspan x='", xs, "' dy='1em'>", string(line), "</tspan>");
        }
        string memory svg = string.concat(
            "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 ",
            Strings.toString(WIDTH * 6),
            " ",
            Strings.toString(HEIGHT * 10),
            "' preserveAspectRatio='xMidYMid meet'><rect width='100%' height='100%' fill='#000'/>",
            "<text x='0' y='0' font-family='monospace' font-size='10' fill='#f4f4f4' xml:space='preserve'>",
            rows,
            "</text></svg>"
        );
        return string.concat("data:image/svg+xml;base64,", Base64.encode(bytes(svg)));
    }

    function animation() public view returns (string memory) {
        string memory html = string.concat(HEAD, render(), TAIL);
        return string.concat("data:text/html;base64,", Base64.encode(bytes(html)));
    }

    function tokenURI() public view returns (string memory) {
        string memory json = string.concat(
            '{',
            '"name":"upgradeTo(Leviathan)",',
            '"description":"Commons.upgradeTo(Leviathan)",',
            '"image":"', image(),
            '","animation_url":"', animation(), '"',
            '}'
        );
        return string.concat("data:application/json;base64,", Base64.encode(bytes(json)));
    }
}
