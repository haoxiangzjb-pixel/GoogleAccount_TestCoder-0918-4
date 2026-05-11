// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title EventExample
 * @dev 演示如何在Solidity合约中定义和触发事件
 */
contract EventExample {
    
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 amount);
    event MessageSent(string message);
    event ValueChanged(uint256 oldValue, uint256 newValue);
    
    uint256 private value;
    
    constructor() {
        value = 0;
    }
    
    /**
     * @dev 触发Transfer事件
     * @param from 发送方地址
     * @param to 接收方地址
     * @param amount 转账金额
     */
    function transfer(address from, address to, uint256 amount) public {
        require(from != address(0), "Invalid from address");
        require(to != address(0), "Invalid to address");
        
        // 触发Transfer事件
        emit Transfer(from, to, amount);
    }
    
    /**
     * @dev 触发MessageSent事件
     * @param message 要发送的消息
     */
    function sendMessage(string calldata message) public {
        // 触发MessageSent事件
        emit MessageSent(message);
    }
    
    /**
     * @dev 更新值并触发ValueChanged事件
     * @param newValue 新值
     */
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(oldValue, newValue);
    }
    
    /**
     * @dev 获取当前值
     * @return 当前的value值
     */
    function getValue() public view returns (uint256) {
        return value;
    }
}
