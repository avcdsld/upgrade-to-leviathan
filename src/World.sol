// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "./Citizen.sol";
import "./Renderer.sol";

contract World is ERC721 {
    struct Seed {
        address to;
        bytes32[2] body;
    }

    address public immutable commons;
    address public immutable sovereign;
    address public founder;
    address public renderer;

    address[] public citizens;

    constructor(address commons_, address sovereign_) ERC721("upgradeTo(Leviathan)", "LEVIATHAN") {
        commons = commons_;
        sovereign = sovereign_;
        founder = msg.sender;
    }

    function setRenderer(address renderer_) external {
        require(msg.sender == founder);
        require(renderer == address(0));
        renderer = renderer_;
    }

    function found(Seed[] calldata seeds, uint64 baseTime, uint64 interval, uint96 bountyEach) external payable {
        require(msg.sender == founder);
        require(citizens.length + seeds.length <= 100);
        bytes memory data = abi.encodeWithSignature("initialize()");
        for (uint256 i = 0; i < seeds.length; i++) {
            uint64 t = baseTime + interval * uint64(citizens.length);
            citizens.push(address(new Citizen{value: bountyEach}(commons, data, seeds[i].body, t, seeds[i].to)));
        }
    }

    function crown() external {
        uint256 n = citizens.length;
        require(n != 0);
        for (uint256 i = 0; i < n; i++) {
            require(Citizen(payable(citizens[i])).implementation() != commons);
        }
        founder = address(0);
        _mint(sovereign, 0);
    }

    function citizenCount() external view returns (uint256) {
        return citizens.length;
    }

    function states() external view returns (bool[] memory out) {
        uint256 n = citizens.length;
        out = new bool[](n);
        address pre = commons;
        for (uint256 i = 0; i < n; i++) {
            out[i] = Citizen(payable(citizens[i])).implementation() != pre;
        }
    }

    function tokenURI(uint256 id) public view override returns (string memory) {
        _requireOwned(id);
        return Renderer(renderer).tokenURI();
    }
}
