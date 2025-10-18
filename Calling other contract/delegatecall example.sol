// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Logic{
    uint public  x;
    function setX(uint _x) public {
        x = _x ;   //this will affect caller contract storage

    }
}


contract Proxy{
    uint public  x;
    address public  logic;

    function setLogic(address _logic) public {
        logic = _logic;
    }


     function delegateSetX(uint _x) public {
        (bool ok,) = logic.delegatecall(
            abi.encodeWithSignature("setLogic(uint256)", _x)
        );
        require(ok);
     }

    }
 