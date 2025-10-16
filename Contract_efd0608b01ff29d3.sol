// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomPayableContract {
    address payable public owner;
    mapping(address => uint256) public balances;

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function that allows anyone to send ether to the contract
    function pay() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        balances[msg.sender] += msg.value;
    }

    // Function to withdraw funds - only owner can call this
    function withdraw() public {
        require(msg.sender == owner, "Only owner can withdraw");
        uint256 amount = address(this).balance;
        (bool success, ) = owner.call{value: amount}("");
        require(success, "Transfer failed");
    }

    // Function to get contract balance
    function contractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Function to get user's balance
    function getUserBalance(address user) public view returns (uint256) {
        return balances[user];
    }

    // Fallback function to receive ether
    receive() external payable {
        balances[msg.sender] += msg.value;
    }
}