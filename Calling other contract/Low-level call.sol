// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B{
    uint public  x;
    function setX(uint _x) public {
        x = _x;
    }
}

contract A{
    function callLowLevel(address bAddr , uint val) public {
        (bool  ok,) = bAddr.call(abi.encodeWithSignature( "setX(uint256)", val));
        require(ok, "Call failed");
    }
}