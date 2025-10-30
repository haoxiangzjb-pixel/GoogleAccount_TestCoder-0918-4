// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract RandomContract {
    address public owner;
    uint256 public value;
    string public name;
    bool public isActive;

    constructor(address _owner, uint256 _value, string memory _name, bool _is_active) {
        owner = _owner;
        value = _value;
        name = _name;
        isActive = _is_active;
    }

    function updateValue(uint256 newValue) public {
        require(msg.sender == owner, "Only owner can update value");
        value = newValue;
    }
}