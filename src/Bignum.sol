// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

abstract contract Bignum {
    uint256 constant MASK = 0xffffffffffffffff;

    function add(uint256[5] memory a, uint256[5] memory b) public pure returns (uint256[5] memory r) {
        uint256 carry;
        for (uint256 i = 0; i < 5; i++) {
            uint256 t = a[i] + b[i] + carry;
            r[i] = t & MASK;
            carry = t >> 64;
        }
    }

    function mul(uint256[5] memory a, uint256 m) public pure returns (uint256[5] memory r) {
        uint256 carry;
        for (uint256 i = 0; i < 5; i++) {
            uint256 t = a[i] * m + carry;
            r[i] = t & MASK;
            carry = t >> 64;
        }
    }

    function div(uint256[5] memory a, uint256 d) public pure returns (uint256[5] memory q, uint256 rem) {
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
            r = mul(r, n - k + j);
            (r,) = div(r, j);
        }
    }
}
