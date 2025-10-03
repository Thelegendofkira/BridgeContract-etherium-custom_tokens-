// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;


import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import { console } from "forge-std/console.sol";
import { Ownable } from "@openzeppelin/contracts/access/Ownable.sol";

contract WJDToken is ERC20,Ownable{ 
    constructor() ERC20("WJD","WJD") Ownable(msg.sender){

    }
    function mint(address ad,uint val) public onlyOwner{
        _mint(ad,val);
    }
    function burn(address _from,uint amount) public onlyOwner{
        _burn(_from,amount);
    }

}