// SPDX-License-Identifier: MIT
pragma solidity 0.8.0;

interface ILendingPool {
    function deposit(address token ,uint amount ,address onBehalf ,uint16 referralCode)external ;
}


contract LendingExample{
    function depositToLending(address pool , address token, uint amount) public {
        //call lending pool deposit
        ILendingPool(pool).deposit(token,amount,msg.sender , 0);
    }
}