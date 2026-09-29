// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

// Uniswap v3 Pool setFeeProtocol — factory owner
contract ProtocolShare is Monstrum {
    event SetFeeProtocol(uint8 feeProtocol0, uint8 feeProtocol1);

    function setFeeProtocol(uint8 feeProtocol0, uint8 feeProtocol1) public {
        emit SetFeeProtocol(feeProtocol0, feeProtocol1);
    }
}
