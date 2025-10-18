// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract B{
    string public message;
    function setMessage(string memory _msg) public {
        message = _msg;
    }
}


contract A{
    function callSetMessage(address bAddr , string memory _msg) public {
        (bool ok,) = bAddr.call(
            abi.encodeWithSignature("setMessag(string)", _msg)
        );
        require(ok, "Call failed");
    }
}