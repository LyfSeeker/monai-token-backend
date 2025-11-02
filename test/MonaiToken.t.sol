// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/MonaiToken.sol";

contract MonaiTokenTest is Test {
    MonaiToken token;
    address owner = address(0x1);
    address minter = address(0x2);
    address user = address(0x3);

    function setUp() public {
        token = new MonaiToken("MonaiToken", "MONAI", 1000 ether);
        token.addMinter(minter);
    }

    function testMintByMinter() public {
        vm.prank(minter);
        token.mint(user, 100 ether);
        assertEq(token.balance(user), 100 ether);
    }

    function testTransfer() public {
        token.transfer(user, 50 ether);
        assertEq(token.balance(user), 50 ether);
    }

    function testPausePreventsTransfer() public {
        token.pause();
        vm.expectRevert("paused");
        token.transfer(user, 1 ether);
    }
}
