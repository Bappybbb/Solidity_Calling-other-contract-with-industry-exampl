// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract B{
    uint public  x;
    function getX() public  view  returns (uint){
        return x;
    }
}


contract A{
     function callStatic(address Aadr)public  view  returns (uint){
        (bool ok,bytes memory data) = Aadr.staticcall(
            abi.encodeWithSignature("getX()")
        ) ;
        require(ok);
        return abi.decode(data, (uint));
     }
}