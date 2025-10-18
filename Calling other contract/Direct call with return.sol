// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract B{
    function add(uint a, uint b) public pure  returns (uint){
      return  a+ b ; 
    }
}

contract A{
    function callAdd(address Addre , uint a, uint b) public  view  returns (uint){
        return B(Addre).add(a,b) ;   //call add and return result
    }
}