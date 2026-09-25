// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";

contract Citizen is ERC1967Proxy {
    address public world;
    bytes32[2] public body;
    uint16 public index;
    uint64 public opensAt;
    address public to;

    constructor(
        address commons,
        bytes memory data,
        address world_,
        bytes32[2] memory body_,
        uint16 index_,
        uint64 opensAt_,
        address to_
    ) payable ERC1967Proxy(commons, data) {
        world = world_;
        body = body_;
        index = index_;
        opensAt = opensAt_;
        to = to_;
    }

    function executed() public view returns (bool) {
        return ERC1967Utils.getImplementation() == to;
    }
}
