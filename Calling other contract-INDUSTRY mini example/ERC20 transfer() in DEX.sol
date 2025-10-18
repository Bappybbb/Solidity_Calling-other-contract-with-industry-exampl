// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
 
 interface IERC20 {
    function transfer(address reipient , uint amount) external  returns (bool);
 }


 contract DexExample{
    function transferToken(address token ,address to, uint amount)public {
        //Directly call ERC20 transfer
        bool ok = IERC20(token).transfer(to,amount);
        require(ok, "ERC20 Transfer failed");
    }
 }




