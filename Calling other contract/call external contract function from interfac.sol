// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IB {
    function foo(uint x) external ;
}

contract A{
    function callFoo(address bAddr , uint x) public {
        IB(bAddr).foo(x);   //Direct call via interface
    }
}