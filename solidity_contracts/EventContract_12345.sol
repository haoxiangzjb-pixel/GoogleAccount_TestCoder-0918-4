// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // Define events
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;
    string public message;

    constructor() {
        value = 0;
        message = "Contract initialized";
        emit LogMessage(message, block.timestamp);
    }

    // Function that triggers ValueChanged event
    function setValue(uint256 _newValue) public {
        uint256 oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }

    // Function that triggers Transfer event
    function transfer(address _to, uint256 _value) public {
        require(_to != address(0), "Invalid address");
        emit Transfer(msg.sender, _to, _value);
    }

    // Function that triggers LogMessage event
    function logMessage(string memory _message) public {
        emit LogMessage(_message, block.timestamp);
    }
}