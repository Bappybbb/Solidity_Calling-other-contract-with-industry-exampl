// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract Logic{
    uint public  x;
    function setX(uint _x)public {
        x = _x;
    }
}

contract Proxy{
    uint public  x;
    address public  logic;

    function setLogic(address _logic)public {
        logic = _logic;
    }


    function updateX(uint _x)public {
        (bool ok,) = logic.delegatecall(
            abi.encodeWithSignature("setX(uint256)",  _x)
        );
        require(ok, "delegatecall failed");
    }
}


//usecase: openZeppelin upgradeable ERC20 / ERC721
