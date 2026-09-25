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

    function populate(address[] calldata cs) public {
        require(msg.sender == founder);
        require(citizens.length + cs.length <= 100);
        for (uint256 i = 0; i < cs.length; i++) {
            citizens.push(cs[i]);
        }
    }

    function population() public view returns (uint256) {
        return citizens.length;
    }

    function tokenURI(uint256 id) public view override returns (string memory) {
        _requireOwned(id);
        return Renderer(renderer).tokenURI();
    }

    function setRenderer(address renderer_) public {
        require(msg.sender == founder);
        renderer = renderer_;
    }
}
