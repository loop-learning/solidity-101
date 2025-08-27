// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Simple contract to demonstrate state variables and access modifiers
contract Hello {
    // Public state variable (readable by anyone)
    address public myAddress;
    // Private state variable (only accessible within this contract)
    address private myAddress1;
    // Internal state variable (accessible within this contract and derived contracts)
    address internal myAddress2;

    // Constructor sets the public address
    constructor(address _myAddress) {
        myAddress = _myAddress;
    }

    // Returns the public address
    function getAddress() public view returns (address) {
        return myAddress;
    }
}
