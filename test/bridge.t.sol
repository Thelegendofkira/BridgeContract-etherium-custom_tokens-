// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/BridgeBase.sol";
import "src/BridgeEth.sol";
import "src/JDToken.sol";
import "src/WJDToken.sol";

contract TestContract is Test{
    BridgeBase BB;
    BridgeEth BE;
    JDToken JD;
    WJDToken WJD;
   
    function setUp() public {
        JD=new JDToken();
        WJD=new WJDToken();
        BB=new BridgeBase(address(WJD));
        BE=new BridgeEth(address(JD));
        
        
    }
    //0xD791f25f04acf67C4B59D97B16D4b5681b72c267
    function test_normalflow() public{
        //mint some tokens to random address
        //approve -> call depostite
        // withdraw -->mint soem tokens-->transfer 
        //check wjdc balance 
        JD.mint(0xD791f25f04acf67C4B59D97B16D4b5681b72c267,100);
        vm.startPrank(0xD791f25f04acf67C4B59D97B16D4b5681b72c267);
        JD.approve(address(BE),100);
        BE.deposite(100);
        //when ever i donot use vm and call a function of a contract then its default deplyser address is sent 
        vm.stopPrank();
        BB.lockedonotherchain(0xD791f25f04acf67C4B59D97B16D4b5681b72c267,100);
        WJD.mint(address(BB),100);
        vm.startPrank(0xD791f25f04acf67C4B59D97B16D4b5681b72c267);
        BB.withdraw(100);
        assertEq(WJD.balanceOf(0xD791f25f04acf67C4B59D97B16D4b5681b72c267), 100);
        assertEq(WJD.balanceOf(address(BB)),0);
        WJD.approve(address(BB),100);
        vm.stopPrank();
        WJD.burn(0xD791f25f04acf67C4B59D97B16D4b5681b72c267,100);
        BE.burnedondes(0xD791f25f04acf67C4B59D97B16D4b5681b72c267,100);
        vm.startPrank(0xD791f25f04acf67C4B59D97B16D4b5681b72c267);
        BE.withdraw(100);
        assertEq(JD.balanceOf(0xD791f25f04acf67C4B59D97B16D4b5681b72c267), 100);

    }

}
