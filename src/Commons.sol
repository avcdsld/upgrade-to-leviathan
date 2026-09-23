// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";
import "./Citizen.sol";
import "./Constellation.sol";

contract Commons {
    function initialize() external payable {}

    function execute() external {
        Citizen self = Citizen(payable(address(this)));
        require(block.timestamp >= self.executionTime());
        ERC1967Utils.upgradeToAndCall(self.to(), "");
        uint256 bounty = address(this).balance;
        if (bounty > 0) {
            (bool paid,) = msg.sender.call{value: bounty}("");
            require(paid);
        }
    }

    function stars() external view returns (uint256[30] memory) {
        bytes32[2] memory body = Citizen(payable(address(this))).body();
        return Constellation.stars(uint256(body[0]), uint256(body[1]));
    }
}
