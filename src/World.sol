// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "./Citizen.sol";
import "./Renderer.sol";

contract World is ERC721 {
    address[] public citizens;
    address public founder;
    address public renderer;

    constructor() ERC721("upgradeTo(Leviathan)", "LEVIATHAN") {
        founder = msg.sender;
        _mint(msg.sender, 0);
    }

    function populate(address[] calldata cs) external {
        require(msg.sender == founder);
        require(citizens.length + cs.length <= 100);
        for (uint256 i = 0; i < cs.length; i++) {
            citizens.push(cs[i]);
        }
    }

    function population() external view returns (uint256) {
        return citizens.length;
    }

    function states() external view returns (bool[] memory out) {
        uint256 n = citizens.length;
        out = new bool[](n);
        for (uint256 i = 0; i < n; i++) {
            out[i] = Citizen(payable(citizens[i])).executed();
        }
    }

    function tokenURI(uint256 id) public view override returns (string memory) {
        _requireOwned(id);
        return Renderer(renderer).tokenURI();
    }

    function setRenderer(address renderer_) external {
        require(msg.sender == founder);
        require(renderer == address(0));
        renderer = renderer_;
    }
}
