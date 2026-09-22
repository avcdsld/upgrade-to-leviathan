// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {ERC1967Utils} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";

contract Citizen is ERC1967Proxy {
    constructor(address commons, bytes memory data) payable ERC1967Proxy(commons, data) {}

    function implementation() external view returns (address) {
        return ERC1967Utils.getImplementation();
    }
}
