// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B{
    mapping (address => uint) public  balances;
    function setBalance(address user, uint val)public {
        balances[user] = val;
    }
}


contract A{
    function callSetBalance(address bAddr , address user , uint val) public {
        (bool ok , ) = bAddr.call(
            abi.encodeWithSignature( "setBalance(address,  uint)",user, val)
        );
        require(ok , "Call failed");
    }
}