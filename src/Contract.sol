// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;


import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import { console } from "forge-std/console.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";
contract LockContract {
    address private usdt_address;
    uint private val;
    mapping(address=>uint) public book;
    constructor(address _usdt){
        usdt_address=_usdt;
    }
    function deposite(uint amount) public{
        require(IERC20(usdt_address).allowance(msg.sender, address(this))>=amount,"insufficient allowance");
        IERC20(usdt_address).transferFrom(msg.sender,address(this), amount);
        book[msg.sender]+=amount;


    }
    function withdraw(uint amount) public{
        require(book[msg.sender]>=amount);
        IERC20(usdt_address).transfer(msg.sender, amount);
        book[msg.sender]-=amount;
    }



 }
