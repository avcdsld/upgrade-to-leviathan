// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract ProtocolShare is Leviathan {
    address sovereign;
    mapping(address => uint256) owed;

    function collectProtocolShare(address to) external {
        payable(to).transfer(owed[sovereign]);
        owed[sovereign] = 0;
    }
}
