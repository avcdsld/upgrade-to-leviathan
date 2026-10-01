// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Render unto Caesar the things which are Caesar's. — Matthew 22:21

// Uniswap V3
contract ProtocolShare is Monstrum {
    event SetFeeProtocol(uint8 feeProtocol0Old, uint8 feeProtocol1Old, uint8 feeProtocol0New, uint8 feeProtocol1New);

    function setFeeProtocol(uint8 feeProtocol0, uint8 feeProtocol1) public {
        require(
            (feeProtocol0 == 0 || (feeProtocol0 >= 4 && feeProtocol0 <= 10))
                && (feeProtocol1 == 0 || (feeProtocol1 >= 4 && feeProtocol1 <= 10))
        );
        emit SetFeeProtocol(0, 0, feeProtocol0, feeProtocol1);
    }
}
