// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B{
    uint public  num;
    function setNum(uint x) public {
        num =x;
    }
}


contract A{
    function callB(address bAddr , uint val) public {
        B(bAddr).setNum(val) ;     //direct call setNum of B
    }
}