// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import { console } from "forge-std/console.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";

contract BridgeBase is Ownable{

    address public  tokenaddress;
    mapping(address=>uint)public book;
    event mintbalance(uint amt);
    event burntokens(uint amt);
    event burned(address indexed depositor,uint amt);
constructor(address _tokenaddress) Ownable(msg.sender){
    tokenaddress=_tokenaddress;
}
function lockedonotherchain(address from,uint amount) public onlyOwner{
book[from]+=amount;
 emit mintbalance(amount);
}
function withdraw(uint val) public{
    require(book[msg.sender]>=val);
   
    IERC20(tokenaddress).transfer(msg.sender, val);
    book[msg.sender]-=val;
    
}
function depositeburn(uint amount) public  onlyOwner{
    require(IERC20(tokenaddress).allowance(msg.sender, address(this)) >= amount, "not enough allowance");
    require(IERC20(tokenaddress).transferFrom(msg.sender, address(this), amount),"failed to trasfer");
    emit burntokens(amount);
    emit burned(msg.sender,amount);
}
}