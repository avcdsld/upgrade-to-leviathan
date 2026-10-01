// SPDX-License-Identifier: WTFPL
pragma solidity ^0.8.37;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "./Citizen.sol";
import "./Renderer.sol";

contract World is ERC721 {
    address[] public citizens;
    address public renderer;

    constructor(address[] memory _citizens, address _renderer) ERC721("upgradeTo(Leviathan)", "LEVIATHAN") {
        for (uint256 i = 0; i < _citizens.length; i++) {
            citizens.push(_citizens[i]);
        }
        renderer = _renderer;
        _mint(msg.sender, 0);
    }

    function population() public view returns (uint256) {
        return citizens.length;
    }

    function executed() public view returns (uint256 n) {
        for (uint256 i = 0; i < citizens.length; i++) {
            (bool ok,) = citizens[i].staticcall(abi.encodeWithSignature("sovereign()"));
            if (ok) n++;
        }
    }

    function roster() public view returns (address[] memory) {
        return citizens;
    }

    function tokenURI(uint256 id) public view override returns (string memory) {
        _requireOwned(id);
        return Renderer(renderer).tokenURI();
    }

    function setRenderer(address renderer_) public {
        require(msg.sender == ownerOf(0));
        renderer = renderer_;
    }
}
