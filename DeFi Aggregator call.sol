// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IOneInch {
    function swap(address srcToken , address dstToken , uint amount)external returns (uint);
}


contract AggregatorExample{
    function swapTokens(address aggregator , address src , address dst , uint amount)public {
        //Aggregator calls multiple DEXs
        IOneInch(aggregator).swap(src,dst ,amount);
    }

    //usecase:linch/Paraswap/Matcha aggregator
}