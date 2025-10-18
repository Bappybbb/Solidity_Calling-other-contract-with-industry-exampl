// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ICrowdFund {
    
 function fundProject(uint projectID)external payable ;

}


contract DAOExample{
    function contribute(address fund , uint projectID) public payable {
        //send Ether + call fundProject
        ICrowdFund(fund).fundProject{value:msg.value}(projectID);
    }
}

//usecase: DAO / Kickstarter-style funding
