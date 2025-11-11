// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;


contract ankitCoin{
        address public owner;
        mapping (address=> uint) public balances;
        uint public totalSupply;
        
        constructor(){
            owner=msg.sender;
        }
        function mint(uint amount) public {
            require(owner == msg.sender);
            balances[msg.sender]+=amount;
            totalSupply+=amount;
        }
        function mintTo(uint amount ,address to) public {
            require(owner == msg.sender);
            balances[to]+=amount;
            totalSupply+=amount;
        }
        function transfer(uint amount , address to) public {
            uint bankbalance=balances[msg.sender];
            require(bankbalance>amount);
            balances[msg.sender]-=amount;
            balances[to]+=amount;
        }
        function burnCoin(uint amount) public {
            uint bankbalance=balances[msg.sender];
            require(bankbalance >amount);
            balances[msg.sender]-=amount;
            totalSupply-=amount;
        }

}