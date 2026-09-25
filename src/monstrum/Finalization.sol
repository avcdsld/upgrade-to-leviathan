// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Finalization is Monstrum {
    mapping(address => bool) finalized;

    function finalize(address who) public {
        finalized[who] = true;
    }
}
