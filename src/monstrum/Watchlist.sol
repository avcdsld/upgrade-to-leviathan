// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The very hairs of your head are all numbered. — Matthew 10:30

contract Watchlist is Monstrum {
    mapping(address => uint256) observations;

    function watchlist(address who) public {
        observations[who]++;
    }
}
