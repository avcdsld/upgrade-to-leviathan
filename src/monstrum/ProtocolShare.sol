// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract ProtocolShare is Monstrum {
    mapping(address => uint256) owed;

    function collectProtocolShare(address to) public {
        payable(to).transfer(owed[sovereign()]);
        owed[sovereign()] = 0;
    }
}
