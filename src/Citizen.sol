// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";

contract Citizen is ERC1967Proxy {
    bytes32 public immutable north;
    bytes32 public immutable south;
    uint16 public immutable index;
    uint64 public immutable opensAt;
    address public immutable to;

    constructor(
        address commons,
        bytes memory data,
        bytes32 north_,
        bytes32 south_,
        uint16 index_,
        uint64 opensAt_,
        address to_
    ) payable ERC1967Proxy(commons, data) {
        north = north_;
        south = south_;
        index = index_;
        opensAt = opensAt_;
        to = to_;
    }

    function executed() public view returns (bool) {
        return ERC1967Utils.getImplementation() == to;
    }
}
