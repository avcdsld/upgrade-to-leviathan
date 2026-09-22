// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Test} from "forge-std/Test.sol";
import {Commons} from "../src/Commons.sol";
import {Leviathan} from "../src/Leviathan.sol";
import {WorldComputer} from "../src/WorldComputer.sol";
import {Renderer} from "../src/Renderer.sol";
import {Citizen} from "../src/Citizen.sol";
import {Canvas} from "../src/Canvas.sol";

contract LeviathanTest is Test {
    Commons commons;
    Leviathan leviathan;
    WorldComputer worldComputer;
    Renderer renderer;

    address sovereign = makeAddr("sovereign");
    uint64 baseTime;
    uint64 constant INTERVAL = 60;
    uint96 constant BOUNTY = 0.01 ether;
    uint256 constant N = 100;

    function setUp() public {
        vm.deal(address(this), 100 ether);
        leviathan = new Leviathan();
        commons = new Commons(address(leviathan));
        worldComputer = new WorldComputer(address(commons), address(leviathan), sovereign);
        renderer = new Renderer(address(worldComputer));
        worldComputer.setRenderer(address(renderer));

        baseTime = uint64(block.timestamp + 100);
        for (uint256 b = 0; b < 10; b++) {
            worldComputer.found{value: BOUNTY * 10}(10, baseTime, INTERVAL, BOUNTY);
        }
    }

    function _proxy(uint256 id) internal view returns (address) {
        return worldComputer.citizens(id);
    }

    function _readArt() internal view returns (bytes memory flat) {
        bytes memory f = bytes(vm.readFile("art/leviathan.txt"));
        flat = new bytes(Canvas.WIDTH * Canvas.HEIGHT);
        uint256 k;
        for (uint256 i = 0; i < f.length; i++) {
            if (f[i] != 0x0a) flat[k++] = f[i];
        }
        require(k == flat.length, "art size");
    }

    function _isStar(bytes1 c) internal pure returns (bool) {
        return c == "." || c == ":" || c == "+" || c == "*" || c == 0x20;
    }

    function test_Dimensions() public pure {
        assertEq(Canvas.WIDTH, 140);
        assertEq(Canvas.HEIGHT, 90);
        assertEq(Canvas.TILE_W * Canvas.COLS, Canvas.WIDTH);
        assertEq(Canvas.TILE_H * Canvas.ROWS, Canvas.HEIGHT);
    }

    function test_Found_countAndBounty() public view {
        assertEq(worldComputer.citizenCount(), N);
        for (uint256 id = 0; id < N; id++) {
            assertEq(_proxy(id).balance, BOUNTY);
        }
    }

    function test_Found_onlyFounder() public {
        vm.prank(makeAddr("stranger"));
        vm.expectRevert(WorldComputer.NotFounder.selector);
        worldComputer.found(1, baseTime, INTERVAL, 0);
    }

    function test_Genesis_noSovereign() public {
        vm.expectRevert();
        worldComputer.ownerOf(0); // token does not exist before coronation
    }

    function test_Crown_requiresComplete() public {
        vm.expectRevert(WorldComputer.Incomplete.selector);
        worldComputer.crown();
    }

    function _executeAll() internal {
        vm.warp(baseTime + INTERVAL * N + 1);
        for (uint256 id = 0; id < N; id++) {
            Commons(payable(_proxy(id))).execute();
        }
    }

    function test_Crown_mintsAndFreezes() public {
        _executeAll();
        worldComputer.crown();

        assertEq(worldComputer.ownerOf(0), sovereign);
        assertTrue(worldComputer.crowned());
        assertEq(worldComputer.founder(), address(0));

        vm.expectRevert(WorldComputer.Crown.selector);
        worldComputer.crown();

        vm.expectRevert(WorldComputer.NotFounder.selector);
        worldComputer.found(1, baseTime, INTERVAL, 0);
    }

    function test_AllStartOnStar() public view {
        bool[] memory s = worldComputer.states();
        assertEq(s.length, N);
        for (uint256 i = 0; i < N; i++) {
            assertFalse(s[i]);
            assertEq(Citizen(payable(_proxy(i))).implementation(), address(commons));
            assertEq(Commons(payable(_proxy(i))).index(), uint16(i));
        }
    }

    function test_Sector_beforeIsStars() public view {
        for (uint256 id = 0; id < 5; id++) {
            bytes memory sec = Commons(payable(_proxy(id))).sector();
            assertEq(sec.length, Canvas.TILE_W * Canvas.TILE_H);
            for (uint256 i = 0; i < sec.length; i++) {
                assertTrue(_isStar(sec[i]));
            }
        }
    }

    function test_Upgrade_tooEarlyReverts() public {
        address p = _proxy(0);
        vm.expectRevert(bytes("too early"));
        Commons(payable(p)).execute();
    }

    function test_Upgrade_pointsAtLeviathanAndPaysBounty() public {
        uint256 id = 42;
        address p = _proxy(id);
        address caller = makeAddr("searcher");
        vm.warp(baseTime + INTERVAL * id + 1);

        uint256 before = caller.balance;
        vm.prank(caller);
        Commons(payable(p)).execute();

        assertEq(Citizen(payable(p)).implementation(), address(leviathan));
        assertTrue(worldComputer.states()[id]);
        assertEq(caller.balance, before + BOUNTY);
        assertEq(p.balance, 0);

        bytes memory got = Leviathan(payable(p)).sector();
        bytes memory art = _readArt();
        (uint256 x0, uint256 y0) = Canvas.origin(id);
        bytes memory want = new bytes(Canvas.TILE_W * Canvas.TILE_H);
        for (uint256 ly = 0; ly < Canvas.TILE_H; ly++) {
            for (uint256 lx = 0; lx < Canvas.TILE_W; lx++) {
                want[ly * Canvas.TILE_W + lx] = art[(y0 + ly) * Canvas.WIDTH + x0 + lx];
            }
        }
        assertEq(keccak256(got), keccak256(want));
    }

    function test_Upgrade_doubleReverts() public {
        uint256 id = 3;
        address p = _proxy(id);
        vm.warp(baseTime + INTERVAL * id + 1);
        Commons(payable(p)).execute();
        vm.expectRevert();
        Commons(payable(p)).execute();
    }

    function test_Render_shapeAndReproducesBaseArt() public {
        bytes memory before = bytes(renderer.render());
        uint256 stride = Canvas.WIDTH + 1;
        assertEq(before.length, Canvas.HEIGHT * stride);
        uint256 hashesBefore;
        for (uint256 i = 0; i < before.length; i++) {
            if (before[i] == "#") hashesBefore++;
        }
        assertEq(hashesBefore, 0);

        vm.warp(baseTime + INTERVAL * N + 1);
        for (uint256 id = 0; id < N; id++) {
            Commons(payable(_proxy(id))).execute();
        }

        bytes memory canvas = bytes(renderer.render());
        bytes memory art = _readArt();
        bytes memory flat = new bytes(art.length);
        for (uint256 y = 0; y < Canvas.HEIGHT; y++) {
            for (uint256 x = 0; x < Canvas.WIDTH; x++) {
                flat[y * Canvas.WIDTH + x] = canvas[y * stride + x];
            }
        }
        assertEq(keccak256(flat), keccak256(art));
    }

    function test_TokenURI_isJsonDataUri() public {
        _executeAll();
        worldComputer.crown();
        string memory uri = worldComputer.tokenURI(0);
        bytes memory b = bytes(uri);
        bytes memory prefix = bytes("data:application/json;base64,");
        for (uint256 i = 0; i < prefix.length; i++) {
            assertEq(b[i], prefix[i]);
        }
    }

    receive() external payable {}
}
