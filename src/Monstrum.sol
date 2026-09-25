// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";
import "./Citizen.sol";

abstract contract Monstrum {
    bytes constant GLYPHS = " .-+#";
    uint256 constant SIZE = 12600;
    uint256 constant INV = 4663;
    uint256 constant MASK = 0xffffffffffffffff;
    uint256 constant STEP = 127;
    uint256 constant PER = 126;

    function upgradeTo(address impl) public {
        Citizen self = Citizen(payable(address(this)));
        (, bytes memory r) = self.world().staticcall(abi.encodeWithSignature("ownerOf(uint256)", uint256(0)));
        require(msg.sender == abi.decode(r, (address)));
        ERC1967Utils.upgradeToAndCall(impl, "");
    }

    function sketch() public view returns (bytes memory out) {
        Citizen self = Citizen(payable(address(this)));
        uint256 north = uint256(self.body(0));
        uint256 south = uint256(self.body(1));
        uint256[30] memory s;
        for (uint256 k = 0; k < 18; k++) {
            s[k] = (north >> (14 * k)) & 0x3fff;
        }
        for (uint256 k = 0; k < 12; k++) {
            s[18 + k] = (south >> (14 * k)) & 0x3fff;
        }

        bytes memory g = glyphs(s);
        uint256 idx = self.index();
        out = new bytes(PER * 3);
        for (uint256 j = 0; j < PER; j++) {
            uint256 p = mulmod(STEP, PER * idx + j, SIZE);
            out[3 * j] = bytes1(uint8(p >> 8));
            out[3 * j + 1] = bytes1(uint8(p));
            out[3 * j + 2] = g[j];
        }
    }

    function glyphs(uint256[30] memory s) public pure returns (bytes memory out) {
        uint256[30] memory c;
        for (uint256 i = 0; i < 30; i++) {
            c[i] = (INV * s[i]) % SIZE;
        }
        for (uint256 i = 1; i < 30; i++) {
            uint256 v = c[i];
            uint256 j = i;
            while (j > 0 && c[j - 1] > v) {
                c[j] = c[j - 1];
                j--;
            }
            c[j] = v;
        }

        uint256[5] memory r;
        for (uint256 m = 0; m < 30; m++) {
            r = add(r, binomial(c[m], m + 1));
        }

        out = new bytes(126);
        for (uint256 j = 0; j < 126; j++) {
            uint256 d;
            (r, d) = divSmall(r, 5);
            out[j] = GLYPHS[d];
        }
    }

    function add(uint256[5] memory a, uint256[5] memory b) public pure returns (uint256[5] memory r) {
        uint256 carry;
        for (uint256 i = 0; i < 5; i++) {
            uint256 t = a[i] + b[i] + carry;
            r[i] = t & MASK;
            carry = t >> 64;
        }
    }

    function mulSmall(uint256[5] memory a, uint256 m) public pure returns (uint256[5] memory r) {
        uint256 carry;
        for (uint256 i = 0; i < 5; i++) {
            uint256 t = a[i] * m + carry;
            r[i] = t & MASK;
            carry = t >> 64;
        }
    }

    function divSmall(uint256[5] memory a, uint256 d) public pure returns (uint256[5] memory q, uint256 rem) {
        uint256 acc;
        for (uint256 i = 5; i > 0; i--) {
            uint256 cur = (acc << 64) | a[i - 1];
            q[i - 1] = cur / d;
            acc = cur % d;
        }
        rem = acc;
    }

    function binomial(uint256 n, uint256 k) public pure returns (uint256[5] memory r) {
        r[0] = 1;
        for (uint256 j = 1; j <= k; j++) {
            r = mulSmall(r, n - k + j);
            (r,) = divSmall(r, j);
        }
    }
}
