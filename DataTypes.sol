// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Demonstrates various Solidity data types
contract DataTypes {
    // Boolean variable
    bool newBool = false;

    /**
     * Unsigned integers:
     * uint8 ranges from 0 to 2**8 - 1
     * uint16 ranges from 0 to 2**16 - 1
     * uint256 ranges from 0 to 2**256 - 1
     */
    uint8 u8 = 255;
    uint16 u16 = 500;
    uint256 u256 = 243823942394;

    /**
     * Signed integers:
     * int8 ranges from -2**7 to 2**7 - 1
     * int256 ranges from -2**255 to 2**255 - 1
     */
    int8 i8 = -128;
    int256 i256 = -423948239084;

    // String variable
    string newString = "Hello World!";

    // Address: 20 bytes or 160 bits (40 hex characters)
    address myAddress = 0x0123456789012345678901234567890123456789;

    // Default values for types
    bool defaultBool; // Defaults to false
    int i; // Defaults to 0 (int256)
    uint u; // Defaults to 0 (uint256)
    address deadAddress; // Defaults to 0x000...0
}