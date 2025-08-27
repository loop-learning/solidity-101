
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

// Interface for a counter contract
interface ICounter {
    function increment() external;
    function decrement() external;
    function getCount() external view returns (uint);
}

// Demonstrates advanced Solidity concepts
contract conceptsV2 {
    // Payable function to accept Ether
    function deposit() public payable {
        // msg.value contains the amount of wei sent
    }

    // Demonstrates three ways to send Ether
    function sendEthers(address payable recipient) public {
    // 1. transfer (forwards 2300 gas, reverts on failure)
    recipient.transfer(1 ether);
    // 2. send (returns bool, does not revert). Return value intentionally ignored for demonstration.
    recipient.send(1 ether); // ignore returned bool
    // 3. call (recommended, forwards all gas, returns success flag). Return values intentionally ignored for demonstration.
    recipient.call{value: 1 ether}(""); // ignore returned (bool, bytes)
    }

    // Fallback function: called when no function matches or Ether sent with data
    fallback() external payable {
        // Custom logic can be added here
    }

    // Receive function: called when Ether is sent without data
    receive() external payable {
        // Custom logic can be added here
    }

    // Demonstrates calling another contract and using try/catch
    function callOtherContract(address counterContractAddress) public {
        ICounter counter = ICounter(counterContractAddress);
        try counter.increment() {
            // Success logic
        } catch {
            // Handle failure
        }
        counter.getCount();
    }

    // Use SafeMath library for uint
    using SafeMath for uint;

    // Adds two numbers using SafeMath
    function calculate(uint a, uint b) public pure returns (uint) {
        return a.add(b);
    }

    // Generates a keccak256 hash from text and number
    function generateHash(
        string memory _text,
        uint _num
    ) public pure returns (bytes32) {
        return keccak256(abi.encodePacked(_text, _num));
    }

    // Demonstrates require, assert, and revert
    function processTransaction(uint amount) public view {
        require(amount > 0, "Amount must be greater than zero");
        assert(amount != type(uint).max);
        if (amount > address(this).balance) {
            revert InsufficientBalance(
                msg.sender,
                amount,
                address(this).balance
            );
        }
    }
}

// Custom error for insufficient balance
error InsufficientBalance(address sender, uint256 amount, uint256 balance);

// Simple SafeMath library for demonstration
library SafeMath {
    function add(uint a, uint b) internal pure returns (uint) {
        uint c = a + b;
        return c;
    }
}
