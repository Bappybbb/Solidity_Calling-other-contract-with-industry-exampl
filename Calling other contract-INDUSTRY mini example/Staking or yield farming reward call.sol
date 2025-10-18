// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IStaking {
   function stake(address token , uint amount) external ;
   function claimReward()  external ;
}


contract StakingExample{
    function stakeToken(address staking ,address token , uint amount) public {
        IStaking(staking).stake(token , amount); //stake token
        IStaking(staking).claimReward();  //claim rewards
    }
}