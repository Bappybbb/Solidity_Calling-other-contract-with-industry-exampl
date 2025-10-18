// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract     B{
    uint public  x;
     uint public  y;

     function setXY(uint _x ,uint _y)public {
        x =_x;
        y=_y;
     }
}


contract A{
    function callSetXY(address bAddr , uint a, uint b) public {
        (bool ok, ) =bAddr.call(
            abi.encodeWithSignature("setXY(uint256 ,uint256)", a ,b )
        );
        require(ok);
    }
}