// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";
import "./Citizen.sol";

contract Commons {
    function initialize() public payable {}

    function execute() public {
        Citizen self = Citizen(payable(address(this)));
        require(block.timestamp >= self.opensAt());
        ERC1967Utils.upgradeToAndCall(self.to(), "");
        uint256 bounty = address(this).balance;
        if (bounty > 0) {
            (bool paid,) = msg.sender.call{value: bounty}("");
            require(paid);
        }
    }

    function sketch() public view returns (bytes memory out) {
        Citizen self = Citizen(payable(address(this)));
        uint256 north = uint256(self.north());
        uint256 south = uint256(self.south());
        out = new bytes(90);
        for (uint256 m = 0; m < 30; m++) {
            uint256 p = m < 18 ? (north >> (14 * m)) & 0x3fff : (south >> (14 * (m - 18))) & 0x3fff;
            out[3 * m] = bytes1(uint8(p >> 8));
            out[3 * m + 1] = bytes1(uint8(p));
            out[3 * m + 2] = ".";
        }
    }
}
