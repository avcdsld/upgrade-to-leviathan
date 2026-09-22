// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Citizen} from "./Citizen.sol";
import {Commons} from "./Commons.sol";

interface IProxyImpl {
    function implementation() external view returns (address);
}

interface IRenderer {
    function tokenURI() external view returns (string memory);
}

contract WorldComputer is ERC721 {
    uint256 public constant TOKEN_ID = 0;

    address public immutable commons;
    address public immutable leviathan;
    address public immutable sovereign;
    address public founder;
    address public renderer;
    bool public crowned;

    address[] public citizens;

    event Crowned(address indexed sovereign);

    error NotFounder();
    error TooMany();
    error RendererSet();
    error Incomplete();
    error Crown();

    constructor(address commons_, address leviathan_, address sovereign_)
        ERC721("upgradeTo(Leviathan)", "LEVIATHAN")
    {
        commons = commons_;
        leviathan = leviathan_;
        sovereign = sovereign_;
        founder = msg.sender;
    }

    function setRenderer(address renderer_) external {
        if (msg.sender != founder) revert NotFounder();
        if (renderer != address(0)) revert RendererSet();
        renderer = renderer_;
    }

    function found(uint256 count, uint64 baseTime, uint64 interval, uint96 bountyEach)
        external
        payable
    {
        if (msg.sender != founder) revert NotFounder();
        if (citizens.length + count > 100) revert TooMany();
        for (uint256 i = 0; i < count; i++) {
            uint256 id = citizens.length;
            bytes memory data =
                abi.encodeCall(Commons.initialize, (uint16(id), baseTime + interval * uint64(id)));
            citizens.push(address(new Citizen{value: bountyEach}(commons, data)));
        }
    }

    // The whole upgradeTo, after every Citizen's. Permissionless, once the body is
    // complete: the single sovereign is minted the token and the setup authority is
    // burned. Genesis had no sovereign; one appears only at the end.
    function crown() external {
        if (crowned) revert Crown();
        uint256 n = citizens.length;
        if (n == 0) revert Incomplete();
        address lev = leviathan;
        for (uint256 i = 0; i < n; i++) {
            if (IProxyImpl(citizens[i]).implementation() != lev) revert Incomplete();
        }
        crowned = true;
        founder = address(0);
        _mint(sovereign, TOKEN_ID);
        emit Crowned(sovereign);
    }

    function citizenCount() external view returns (uint256) {
        return citizens.length;
    }

    function states() external view returns (bool[] memory out) {
        uint256 n = citizens.length;
        out = new bool[](n);
        address lev = leviathan;
        for (uint256 i = 0; i < n; i++) {
            out[i] = IProxyImpl(citizens[i]).implementation() == lev;
        }
    }

    function tokenURI(uint256 id) public view override returns (string memory) {
        _requireOwned(id);
        return IRenderer(renderer).tokenURI();
    }
}
