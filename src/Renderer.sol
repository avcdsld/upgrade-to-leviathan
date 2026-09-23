// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "./World.sol";
import "./Citizen.sol";
import "./Commons.sol";
import "./leviathan/Leviathan.sol";
import "@openzeppelin/contracts/utils/Base64.sol";
import "@openzeppelin/contracts/utils/Strings.sol";

contract Renderer {
    World public immutable world;

    constructor(address world_) {
        world = World(world_);
    }

    uint256 private constant WIDTH = 140;
    uint256 private constant HEIGHT = 90;
    uint256 private constant SIZE = 12600;
    uint256 private constant PER = 126;
    uint256 private constant STEP = 127;

    function bodyPosition(uint256 citizen, uint256 j) internal pure returns (uint256) {
        return mulmod(STEP, citizen * PER + j, SIZE);
    }

    function render() external view returns (string memory) {
        bytes memory grid = new bytes(SIZE);
        bool[] memory isBody = new bool[](SIZE);
        bytes memory starCount = new bytes(SIZE);
        for (uint256 i = 0; i < SIZE; i++) {
            grid[i] = 0x20;
        }

        uint256 n = world.citizenCount();
        address pre = world.commons();
        for (uint256 i = 0; i < n; i++) {
            address c = world.citizens(i);
            if (Citizen(payable(c)).implementation() != pre) {
                bytes memory g = Leviathan(c).glyphs();
                for (uint256 j = 0; j < PER; j++) {
                    uint256 p = bodyPosition(i, j);
                    grid[p] = g[j];
                    isBody[p] = true;
                }
            } else {
                uint256[30] memory s = Commons(c).stars();
                for (uint256 m = 0; m < 30; m++) {
                    uint256 p = s[m];
                    if (uint8(starCount[p]) < 255) {
                        starCount[p] = bytes1(uint8(starCount[p]) + 1);
                    }
                }
            }
        }

        for (uint256 p = 0; p < SIZE; p++) {
            if (!isBody[p]) {
                uint8 c = uint8(starCount[p]);
                if (c == 1) grid[p] = ".";
                else if (c == 2) grid[p] = "+";
                else if (c == 3) grid[p] = "*";
                else if (c >= 4) grid[p] = "#";
            }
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

    function image() public view returns (string memory) {
        bytes memory canvas = bytes(this.render());
        uint256 stride = WIDTH + 1;
        string memory rows = "";
        for (uint256 y = 0; y < HEIGHT; y++) {
            bytes memory line = new bytes(WIDTH);
            for (uint256 x = 0; x < WIDTH; x++) {
                line[x] = canvas[y * stride + x];
            }
            rows = string.concat(rows, "<tspan x='0' dy='1em'>", string(line), "</tspan>");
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

    string private constant _HEAD =
        "<!doctype html><html><head><meta charset='utf-8'><style>html,body{margin:0;height:100%;background:#000;overflow:hidden}svg{position:fixed;inset:0;width:100%;height:100%}</style></head><body><svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 840 900' preserveAspectRatio='xMidYMid meet'><rect width='100%' height='100%' fill='#000'/><text id='t' x='0' y='0' font-family='ui-monospace,monospace' font-size='10' fill='#f4f4f4' xml:space='preserve'></text></svg><script>const body=`";

    string private constant _TAIL =
        "`.split(String.fromCharCode(10));const LAD=[32,46,45,43,35],RK=new Int8Array(128);RK[46]=1;RK[45]=2;RK[43]=3;RK[35]=4;const P=new Float32Array(100);for(let i=0;i<100;i++){const s=Math.sin(i*127.1)*43758.5453;P[i]=(s-Math.floor(s))*6.2832;}const rev=new Float32Array(100).fill(1),g=new Uint16Array(12600);const NS='http://www.w3.org/2000/svg',T=document.getElementById('t'),sp=[];for(let y=0;y<90;y++){const e=document.createElementNS(NS,'tspan');e.setAttribute('x','0');e.setAttribute('dy','1em');T.appendChild(e);sp.push(e);}function bp(i,j){return (127*(126*i+j))%12600;}function h(p){const v=Math.sin(p*12.9898+78.233)*43758.5453;return v-Math.floor(v);}let bt=0;function f(){bt+=0.016;for(let i=0;i<100;i++)rev[i]=1-0.26*(0.5-0.5*Math.cos(bt*0.5+0.5*P[i]));g.fill(32);for(let i=0;i<100;i++){const d=1-rev[i];for(let j=0;j<126;j++){const p=bp(i,j);const c=body[(p/140)|0].charCodeAt(p%140);const r=RK[c];if(r>1&&d>0.02){const st=(d*5*(0.3+1.2*h(p)))|0;g[p]=LAD[r-st>1?r-st:1];}else g[p]=c;}}for(let y=0;y<90;y++){let s='';const o=y*140;for(let x=0;x<140;x++)s+=String.fromCharCode(g[o+x]);sp[y].textContent=s;}requestAnimationFrame(f);}requestAnimationFrame(f);</script></body></html>";

    function animation() public view returns (string memory) {
        string memory html = string.concat(_HEAD, this.render(), _TAIL);
        return string.concat("data:text/html;base64,", Base64.encode(bytes(html)));
    }

    function tokenURI() external view returns (string memory) {
        string memory json = string.concat(
            '{"name":"upgradeTo(Leviathan)",',
            '"description":"Commons.upgradeTo(Leviathan)",',
            '"image":"',
            image(),
            '","animation_url":"',
            animation(),
            '"}'
        );
        return string.concat("data:application/json;base64,", Base64.encode(bytes(json)));
    }
}
