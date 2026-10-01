// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// It is finished. — John 19:30

contract Finalization is Monstrum {
    mapping(address => bool) finalized;

    function finalize(address who) public {
        require(!finalized[who]);
        finalized[who] = true;
    }
}
