// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The redemption of the purchased possession. — Ephesians 1:14

// Tether
contract Redeem is Monstrum {
    event Redeem(uint256 amount);

    function redeem(uint256 amount) public {
        emit Redeem(amount);
    }
}
