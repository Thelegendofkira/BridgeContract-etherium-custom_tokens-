// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;


import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import { console } from "forge-std/console.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";

contract JDToken is ERC20,Ownable{
    constructor() ERC20("JD","JD") Ownable(msg.sender){

    }
    function mint(address ad,uint val) public onlyOwner{
        _mint(ad,val);
    }

}