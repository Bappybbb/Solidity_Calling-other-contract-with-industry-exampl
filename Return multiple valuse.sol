// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract B{
    function values() public  pure returns (uint, uint) {
        return (2,3);
    }    
}

contract A{
    function callValues(address bAddr)public   returns (uint, uint){
        (bool ok , bytes memory data) = bAddr.call(
            abi.encodeWithSignature("values()")
        );
        require(ok);
        return abi.decode(data, (uint,uint));
    }
}

/*🔍 কেন staticcall ব্যবহার করবো?

call() → state change করতে পারে (write operation)।

staticcall() → শুধুমাত্র পড়তে (read-only) ব্যবহৃত হয়, view/pure ফাংশনের জন্য আদর্শ।

তুমি যেহেতু শুধু values() থেকে রিটার্ন নিচ্ছো, তাই staticcall পারফেক্ট ✅