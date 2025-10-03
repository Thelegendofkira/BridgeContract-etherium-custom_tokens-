// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/Contract.sol";
import "src/usdt.sol";

contract TestContract is Test {
     LockContract lc;
     usdt us;

    function setUp() public {
        us=new usdt();
        lc=new LockContract(address(us));
        
    }

    function test_deposite() public{
        us.mint(0xD791f25f04acf67C4B59D97B16D4b5681b72c267,100);
        vm.startPrank(0xD791f25f04acf67C4B59D97B16D4b5681b72c267);
        us.approve(address(lc),100);
        lc.deposite(100);
        assertEq(us.balanceOf(0xD791f25f04acf67C4B59D97B16D4b5681b72c267), 0);
        assertEq(us.balanceOf(address(lc)), 100);

        lc.withdraw(100);
         assertEq(us.balanceOf(0xD791f25f04acf67C4B59D97B16D4b5681b72c267), 100);
        assertEq(us.balanceOf(address(lc)), 0);

        }
}
