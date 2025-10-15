// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event NewUser(address indexed user, string name);

    // 存储变量
    mapping(address => uint256) public balances;
    mapping(address => string) public userNames;

    // 触发Transfer事件的函数
    function sendFunds(address _to, uint256 _value) public payable {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 触发LogMessage事件的函数
    function logAction(string memory _message) public {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }

    // 触发NewUser事件的函数
    function registerUser(string memory _name) public {
        userNames[msg.sender] = _name;
        
        // 触发NewUser事件
        emit NewUser(msg.sender, _name);
    }

    // 充值函数
    function deposit() public payable {
        balances[msg.sender] += msg.value;
        emit LogMessage("Deposit made", block.timestamp);
    }
}