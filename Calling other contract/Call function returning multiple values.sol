// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract B {
    function getData() public pure returns (uint, string memory) {
        return (40, "Bappy");
    }
}

contract A {
    function callgetData(address bAddr) public view returns (uint, string memory) {
        (bool ok, bytes memory data) = bAddr.staticcall(   // ✅ staticcall ব্যবহার
            abi.encodeWithSignature("getData()")           // ✅ সঠিক signature
        );
        require(ok, "Call failed");
        return abi.decode(data, (uint, string));
    }
}
