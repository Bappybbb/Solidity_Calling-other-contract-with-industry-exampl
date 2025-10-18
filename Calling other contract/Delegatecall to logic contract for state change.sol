// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Logic{
    uint public  x;

    function increase(uint val) public {
        x += val;
    }
 
}

contract Proxy{
    uint public  x;
    address public  logic;
    function setLogic(address _logic) public {
        logic = _logic;
    }

    function delegateIncrease (uint val) public {
        (bool ok, ) = logic.call(
            abi.encodeWithSignature( "increase(uint256)", val)
        );
        require(ok , "Delegatecall failed");
    }
}