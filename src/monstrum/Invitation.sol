// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Friend, how camest thou in hither? — Matthew 22:12

contract Invitation is Monstrum {
    mapping(address => address) invitedBy;

    function requireInvitedBy(address sponsor) public {
        require(invitedBy[msg.sender] == address(0) && sponsor != msg.sender);
        invitedBy[msg.sender] = sponsor;
    }
}
