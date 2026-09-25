// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";

contract Citizen is ERC1967Proxy {
    address public world;
    bytes32[2] public body;
    uint16 public index;
    address public to;
    uint64 public opensAt;

    constructor(
        address commons,
        bytes memory data,
        address _world,
        bytes32[2] memory _body,
        uint16 _index,
        address _to,
        uint64 _opensAt
    ) payable ERC1967Proxy(commons, data) {
        world = _world;
        body = _body;
        index = _index;
        to = _to;
        opensAt = _opensAt;
    }
}
