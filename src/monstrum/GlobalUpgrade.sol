// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// The Papacy is the Ghost of the deceased Roman Empire. — Hobbes, Leviathan

// Tether
contract GlobalUpgrade is Monstrum {
    event Deprecate(address newAddress);

    function deprecate(address _upgradedAddress) public {
        emit Deprecate(_upgradedAddress);
    }
}
