// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Demonstrates the use of modifiers for access control
contract AccessControl {
    // Owner address
    address public owner;

    // Set the contract deployer as the owner
    constructor() {
        owner = msg.sender;
    }

    // Modifier to restrict access to only the owner
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    // Function that can only be called by the owner
    function add(uint a, uint b) public view onlyOwner returns (uint) {
        return a + b;
    }
}
