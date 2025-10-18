// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract C{
    uint public  value;
    function set(uint x) public {
        value = x ;
    }
}


contract B{
    function callC(address cAddr , uint x) public {
        (bool ok , ) = cAddr.call(
            abi.encodeWithSignature(
                "set(uint256)", x)
        );
        require(ok, "C call failed");
    }
}