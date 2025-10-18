// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue);
    }
    
    function updateValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        // Trigger the ValueChanged event
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    function makeTransfer(address to, uint256 amount) public {
        // Trigger the Transfer event
        emit Transfer(msg.sender, to, amount);
    }
    
    function logSomething(string memory message) public {
        // Trigger the LogMessage event
        emit LogMessage(message, block.timestamp);
    }
}