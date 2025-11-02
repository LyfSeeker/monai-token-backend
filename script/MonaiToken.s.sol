// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/MonaiToken.sol"; // Import your token

contract MonaiTokenScript is Script {
    
    function run() public {
        // This tells foundry to start "broadcasting" transactions
        // using the private key you'll provide in the command.
        vm.startBroadcast();

        // Deploy the contract with the same constructor arguments
        // from your test: (Name, Symbol, Initial Supply)
        MonaiToken token = new MonaiToken("MonaiToken", "MONAI", 1000 ether);

        // Stop broadcasting
        vm.stopBroadcast();

        // Log the new contract address to your console
        console.log("MonaiToken deployed to:", address(token));
    }
}
