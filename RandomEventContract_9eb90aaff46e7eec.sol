// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomEventContract {
    // Define different events
    event UserRegistered(address indexed user, string name, uint256 registrationTime);
    event PaymentReceived(address indexed from, uint256 amount, string reason);
    event StatusUpdated(string oldStatus, string newStatus, uint256 updateTime);
    
    mapping(address => bool) public registeredUsers;
    string public currentStatus;
    
    constructor() {
        currentStatus = "Active";
        emit StatusUpdated("None", "Active", block.timestamp);
    }
    
    function registerUser(string memory name) public {
        require(!registeredUsers[msg.sender], "User already registered");
        registeredUsers[msg.sender] = true;
        // Trigger the UserRegistered event
        emit UserRegistered(msg.sender, name, block.timestamp);
    }
    
    function receivePayment(string memory reason) public payable {
        require(msg.value > 0, "Payment must be greater than 0");
        // Trigger the PaymentReceived event
        emit PaymentReceived(msg.sender, msg.value, reason);
    }
    
    function updateStatus(string memory newStatus) public {
        string memory oldStatus = currentStatus;
        currentStatus = newStatus;
        // Trigger the StatusUpdated event
        emit StatusUpdated(oldStatus, newStatus, block.timestamp);
    }
}