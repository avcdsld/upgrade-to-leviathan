// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import "@openzeppelin/contracts/proxy/ERC1967/ERC1967Utils.sol";

contract Citizen is ERC1967Proxy {
    bytes32 private immutable _north;
    bytes32 private immutable _south;
    uint64 public immutable executionTime;
    address public immutable to;

    constructor(address commons, bytes memory data, bytes32[2] memory body_, uint64 executionTime_, address to_)
        payable
        ERC1967Proxy(commons, data)
    {
        _north = body_[0];
        _south = body_[1];
        executionTime = executionTime_;
        to = to_;
    }

    function body() external view returns (bytes32[2] memory) {
        return [_north, _south];
    }

    function implementation() external view returns (address) {
        return ERC1967Utils.getImplementation();
    }
}
