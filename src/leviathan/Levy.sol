// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "../Leviathan.sol";

contract Levy is Leviathan {
    address sovereign;

    function levy(uint256 amount) external payable {
        require(msg.value >= amount);
        payable(sovereign).transfer(amount);
    }
}
