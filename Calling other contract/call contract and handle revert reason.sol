// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B {
    function fail() public pure {
        require(false, "Failed intentionally");
    }
}

contract A {
    function callAndCatch(address bAddr) public returns (string memory) {
        (bool ok, bytes memory data) = bAddr.call(
            abi.encodeWithSignature("fail()")
        );

        if (!ok) {
            return "Call failed";  // ✅ ব্যর্থ হলে এটাই রিটার্ন হবে
        } else {
            return "Call succeeded"; // ✅ সফল হলে এটাই রিটার্ন হবে
        }
    }
}
