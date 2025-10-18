// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


contract B{
    event Called(string func);

    fallback() external payable { 
        emit Called("Fallback called");
    }
}


contract A{
    function callFallback(address bAddr)public {
        (bool ok,) = bAddr.call(""); //Triggers fallback()
        require(ok);
    }
}