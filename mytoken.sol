//SPDX-Licence-Identifier: MIT
pragma solidity ^0.8.0;

contract myToken {
    string public name = "Tentor Coin";
    string public symbol = "TTC";
    uint public totalSupply = 1000000;

    mapping(address => uint) public balanceOf;

    constructor() {
        balanceOf[msg.sender] = totalSupply;
    }

    function transfer(address _to, uint _value) public {
        require(
            balanceOf[msg.sender] >= _value,
            "insufficient balance"
        );
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        }
}