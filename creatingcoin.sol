// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;


contract ankitCoin{
        string public coinName="ankitCoin";
        string public coinSymbol="ank";
        address public owner;
        mapping (address=> uint) public balances;
        uint public totalSupply;
        mapping (address=> mapping (address=> uint)) allowances;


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
        function approve(address _spender,uint256 _value) public returns (bool success){
            allowances[msg.sender][_spender]=_value;
            return true;
        }
        function transferForm(address from,address to ,uint amount) public{
              uint senderbankbalance=balances[from];
              require(amount < senderbankbalance);
              uint currentallowance=allowances[from][msg.sender];
              require(amount<currentallowance);
              balances[from]-=amount;
              balances[to]+=amount;
              allowances[from][msg.sender]-=amount;

        }
}