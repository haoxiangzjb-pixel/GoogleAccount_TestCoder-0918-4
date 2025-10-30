// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 indexed timestamp);
    event UserAction(address indexed user, string action);

    // 存储余额的映射
    mapping(address => uint256) public balances;

    constructor() {
        balances[msg.sender] = 1000;
    }

    // 触发Transfer事件的函数
    function transfer(address _to, uint256 _value) public {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
    }

    // 触发LogMessage事件的函数
    function logSomething(string memory _message) public {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }

    // 触发UserAction事件的函数
    function performAction(string memory _action) public {
        // 触发UserAction事件
        emit UserAction(msg.sender, _action);
    }

    // 存款函数，也会触发事件
    function deposit(uint256 _amount) public payable {
        require(_amount > 0, "Amount must be greater than 0");
        
        balances[msg.sender] += _amount;
        
        // 触发Transfer事件表示存款
        emit Transfer(address(0), msg.sender, _amount);
    }
}