//SPDX-License-Identifier:MIT
pragma solidity 0.8.20;

contract Vulnerable {
    mapping(address => uint256) public balance;

    function deposit () public payable {
         balance[msg.sender] +=msg.value;
    }
     function withdraw() payable {
        uint256 bal = balances[msg.sender];

        require(bal>0);
        (bool sent,)= msg.sender.call{value :bal}("");
        require(sent,"Failed to send ether");

        balances[msg.sender]=0;

     }
}