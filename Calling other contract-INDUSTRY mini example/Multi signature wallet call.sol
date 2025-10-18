// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface   IGnosisSafe{
     function execTransaction(address to,uint value , bytes calldata data ,uint8 operation) external returns (bool);
}



contract MultisigExample{
    function executeTransaction(address safe,address to ,uint value,bytes memory data)public {
        //Multisig wallet executes transaction
        IGnosisSafe(safe).execTransaction(to,value,data,0);
    }
}

//usecase:Gnosis safe / MultiSig wallets