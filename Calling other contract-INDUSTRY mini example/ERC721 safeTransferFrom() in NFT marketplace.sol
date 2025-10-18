// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
interface IERC721 {
    function safeTransferFrom(address from, address to,uint tokenId) external ;
}


contract NftMarket{
    function transferNFT(address nft , address from,address to,uint tokenId)public {
        //safe Transfer NFT
        IERC721(nft).safeTransferFrom(from,to,tokenId);
    }
}