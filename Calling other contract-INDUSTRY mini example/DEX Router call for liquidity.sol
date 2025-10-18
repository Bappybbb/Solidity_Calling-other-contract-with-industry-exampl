// SPDX-License-Identifier: MIT
pragma solidity 0.8.0;
/*DEX Router contract liquidity ব্যবস্থাপনা এবং swapping-এর “gateway”।
এটি liquidity add/remove এবং swap-এর সমস্ত low-level call (pair, factory, token approval ইত্যাদি) স্বয়ংক্রিয়ভাবে handle করে।*/



interface  IRouter {
    function addLiquidity(address token, uint amount)external ;
}


contract DexRouter{
    function provideLiquidity(address router,address token,uint amount) public {
        //low-level call
        (bool ok , ) =router.call(
            abi.encodeWithSignature( " addLiquidity(address,uint256) ", token, amount)
        );
        require(ok, "Add liquidity failed");
    }
}