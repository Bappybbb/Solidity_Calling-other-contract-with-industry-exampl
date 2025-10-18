// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract B{
    uint[]  public numbers;
    function setNumbers(uint[] memory nums) public {
        numbers = nums;
    }
}

contract A{
    function callSetNumbers(address bAddr , uint[] memory nums) public {
        (bool ok,) = bAddr.call(
            abi.encodeWithSignature("setNumbers(uint256[]),", nums)
        );
        require(ok, "call failed");
    }
}