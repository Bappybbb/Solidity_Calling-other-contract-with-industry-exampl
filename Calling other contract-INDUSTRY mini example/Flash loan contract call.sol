// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


 interface IAaveFlashLoan {
    function flashLoan(address receiver , address asset , uint amount , bytes calldata params)external ;
 }

 contract FlashLoanExample{
    function executeFlashLoan(address aave, address asset , uint amount) public {
        IAaveFlashLoan(aave).flashLoan(address(this), asset , amount , "");
    }
 }

 //usecase:Aave / dYdX flash loan