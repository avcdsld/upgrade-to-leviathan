// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import {Test} from "forge-std/Test.sol";
import {Constellation} from "../src/Constellation.sol";

// On-chain decode must match the Phase A generator (art/constellations.json).
contract ConstellationTest is Test {
    function _check(uint256 lo, uint256 hi, string memory body) internal pure {
        assertEq(keccak256(Constellation.glyphs(lo, hi)), keccak256(bytes(body)));
    }

    function test_citizen0() public pure {
        _check(
            0x638945844544c96f456083542b2f622e0325148c7d4f00235c4a2e643e89cab,
            0x52aac67a6fa8414824559b0b9c201735304001209c,
            "----     ..-+.  -#  .++    .  .---#..  -+ +   +  - +-     -++ -# -# #.#. #++. -..  -+-.+++- -+### ##-.   ...-++   # . ++ . -  "
        );
    }

    function test_citizen42() public pure {
        _check(
            0x731f0dd2aa944d4d3e34a91f8c4abe7abaeaffe23e19d927924317a54b95713,
            0x75f70f11f1066288120e06d60179c0d8390b55004a,
            "+ --.  . +#+.. +  - .-...##+  ---+. ###+---+ .  -+#  -- ##++####+#    --+.-  -   -+-.  .+- + ...--...-..-++-- - -  -  --.  +  "
        );
    }

    function test_citizen99() public pure {
        _check(
            0xc2e107991d24aa4c1071c38a60a45160c8bb6f497083fd498b20c30daaa994d,
            0x80c407173b8d0e7229668a17d9853b44dd3513896c,
            " -+.-.- #     .--+#-#+#  ## +---.  -  ----+  -+  .++ . -.+  .--#.-- + -#   - -+-++   --.#- #-#-- -++ +.+.# -      .#+#..   #+#"
        );
    }
}
