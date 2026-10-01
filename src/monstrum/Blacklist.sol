// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Without having done anything wrong, he was arrested one fine morning. — Kafka, The Trial

// Tether
contract Blacklist is Monstrum {
    mapping(address => bool) isBlackListed;

    event AddedBlackList(address _user);

    function addBlackList(address _evilUser) public {
        isBlackListed[_evilUser] = true;
        emit AddedBlackList(_evilUser);
    }
}
