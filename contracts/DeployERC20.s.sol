// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../contracts/ERC20Template.sol";

contract DeployERC20 is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        string memory name = vm.envOr("TOKEN_NAME", string("BaseToken"));
        string memory sym  = vm.envOr("TOKEN_SYMBOL", string("BTK"));
        uint256 maxSupply = vm.envOr("TOKEN_MAX_SUPPLY", uint256(1_000_000 ether));

        vm.startBroadcast(pk);
        BaseToken t = new BaseToken(name, sym, maxSupply);
        console.log("BaseToken deployed to:", address(t));
        console.log("name  :", name);
        console.log("symbol:", sym);
        console.log("max   :", maxSupply);
        vm.stopBroadcast();
    }
}
