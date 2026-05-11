// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 amount);
    event MessageSent(string message);
    event ValueChanged(uint256 oldValue, uint256 newValue);

    uint256 public value;
    address public owner;

    constructor() {
        owner = msg.sender;
        value = 0;
    }

    // 触发 Transfer 事件
    function transfer(address to, uint256 amount) external {
        require(to != address(0), "Invalid address");
        emit Transfer(msg.sender, to, amount);
    }

    // 触发 MessageSent 事件
    function sendMessage(string calldata message) external {
        emit MessageSent(message);
    }

    // 触发 ValueChanged 事件
    function setValue(uint256 newValue) external {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(oldValue, newValue);
    }

    // 获取当前值
    function getValue() external view returns (uint256) {
        return value;
    }
}
