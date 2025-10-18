// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract B{
    uint public  received;
    receive() external payable { 
        received += msg.value;
    }
}

contract A{
    function sendEther(address payable bAddr)public  payable {
        (bool ok,) = bAddr.call{value:msg.value}("");
        require(ok , "Ether send failed");
    }
}