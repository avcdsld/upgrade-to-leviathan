// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Tether USDT 0xdAC17F958D2ee523a2206206994597C13D831ec7
contract GlobalUpgrade is Monstrum {
    event Deprecate(address newAddress);

    function deprecate(address _upgradedAddress) public {
        emit Deprecate(_upgradedAddress);
    }
}
