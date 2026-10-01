// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Let there be light: and there was light. — Genesis 1:3

// Tether
contract Issue is Monstrum {
    event Issue(uint256 amount);

    function issue(uint256 amount) public {
        emit Issue(amount);
    }
}
