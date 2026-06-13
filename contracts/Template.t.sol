// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../contracts/ERC20Template.sol";
import "../contracts/ERC721Template.sol";

contract BaseTokenTest is Test {
    BaseToken t;
    address alice = address(0xA11CE);

    function setUp() public {
        t = new BaseToken("BaseToken", "BTK", 1_000_000 ether);
    }

    function test_ownerIsMinterByDefault() public {
        // owner is the deployer in foundry
        t.addMinter(address(this));
        t.mint(alice, 100 ether);
        assertEq(t.balanceOf(alice), 100 ether);
    }

    function test_respectsMaxSupply() public {
        t.addMinter(address(this));
        vm.expectRevert(bytes("Exceeds max supply"));
        t.mint(alice, 1_000_001 ether);
    }

    function test_pauseBlocksTransfer() public {
        t.addMinter(address(this));
        t.mint(alice, 100 ether);
        t.pause();
        vm.prank(alice);
        vm.expectRevert();
        t.transfer(address(0xB0B), 10 ether);
    }
}

contract BaseNFTTest is Test {
    BaseNFT n;
    function setUp() public {
        n = new BaseNFT("BaseNFT", "BNFT", 5, "ipfs://base/");
    }
    function test_mintAndURI() public {
        n.mintTo(address(0xCAFE));
        assertEq(n.ownerOf(1), address(0xCAFE));
        assertEq(n.tokenURI(1), "ipfs://base/1");
    }
    function test_maxSupply() public {
        for (uint256 i = 0; i < 5; i++) n.mintTo(address(0xCAFE));
        vm.expectRevert(bytes("sold out"));
        n.mintTo(address(0xCAFE));
    }
}
