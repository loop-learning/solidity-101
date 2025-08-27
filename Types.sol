// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

// Demonstrates state, local, and global variables
contract Variables {
    // State variable stored on the blockchain
    uint256 public i256 = 1e10;

    // Function to demonstrate local and global variables
    function performAction() public view {
        // Local variable (not stored on blockchain)
        uint256 i256local = 10;

        // Global variable (block timestamp)
        uint256 timestamp = block.timestamp;
    }
}
