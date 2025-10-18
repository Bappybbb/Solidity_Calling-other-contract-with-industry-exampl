// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B {
    function multilpy(uint a, uint b) public pure returns (uint) {
        return a * b;
    }
}

contract A {
    function callMul(address bAddr, uint a, uint b) public pure returns (uint) {
        (bool ok, bytes memory data) = bAddr.call(
            abi.encodeWithSignature("multilpy(uint256,uint256)", a, b)
        );
        require(ok, "Call failed");
        return abi.decode(data, (uint));
    }
     
}
