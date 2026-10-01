// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Beware of men. — Matthew 10:17

contract CounterpartyScreening is Monstrum {
    mapping(address => bool) flagged;

    function screenCounterparty(address to) public view {
        require(!flagged[msg.sender] && !flagged[to]);
    }
}
