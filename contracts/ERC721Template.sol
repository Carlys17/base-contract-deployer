// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title BaseNFT — minimal ERC-721 with owner-only mint + max supply.
contract BaseNFT is ERC721, Ownable {
    uint256 public nextId;
    uint256 public maxSupply;
    string  public baseURI;

    constructor(string memory name_, string memory symbol_, uint256 _maxSupply, string memory _baseURI)
        ERC721(name_, symbol_) Ownable(msg.sender)
    {
        maxSupply = _maxSupply;
        baseURI   = _baseURI;
    }

    function mintTo(address to) external onlyOwner {
        require(nextId < maxSupply, "sold out");
        _safeMint(to, ++nextId);
    }

    function setBaseURI(string calldata uri) external onlyOwner {
        baseURI = uri;
    }

    function _baseURI() internal view override returns (string memory) { return baseURI; }
}
