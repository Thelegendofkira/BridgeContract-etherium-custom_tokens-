// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import { console } from "forge-std/console.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";
contract BridgeEth is Ownable{
    address  public tokenaddress;
    mapping(address=>uint) public pendingbalance;
    constructor(address _ta) Ownable(msg.sender){
        tokenaddress=_ta;
    }
    event lockedonsrc(address indexed depositor,uint amt);
    function deposite(uint value) public{
        
        require(IERC20(tokenaddress).allowance(msg.sender, address(this))>=value);
        IERC20(tokenaddress).transferFrom(msg.sender, address(this), value);
        emit lockedonsrc(msg.sender, value);
    }
    function withdraw(uint value)public{
        require(pendingbalance[msg.sender]>=value);
        pendingbalance[msg.sender]-=value;
        IERC20(tokenaddress).transfer(msg.sender, value);

    }
    function burnedondes(address from,uint value) public onlyOwner{
        pendingbalance[from]+=value;
        
    }
}