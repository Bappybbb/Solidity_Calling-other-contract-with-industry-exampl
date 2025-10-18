// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B{
    function value() public  pure returns (uint ,uint)   {
         return (1, 3);
  }  
 }



 contract A{
      function  callValues(address bAddr)public  returns (uint, uint){
        (bool ok ,bytes memory data ) = bAddr.call(
            abi.encodeWithSignature( "value()"   ) 
        );
        require(ok );
        return abi.decode(data, (uint, uint));
       }
 }