// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Monstrum.sol";

contract Levy is Monstrum {
    address sovereign;

    function levy(uint256 amount) external payable {
        require(msg.value >= amount);
        payable(sovereign).transfer(amount);
    }
}
