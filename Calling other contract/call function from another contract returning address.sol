// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B {
    function getOwner() public pure returns (address) {
        return 0x0000000000000000000000000000000000000Ead; // ঠিক করা address (২০ বাইট)
    }
}

contract A {
    function callGetOwner(address bAddr) public returns (address) {
        (bool ok, bytes memory data) = bAddr.call(
            abi.encodeWithSignature("getOwner()")
        );
        require(ok, "Call failed");
        return abi.decode(data, (address));
    }
}
