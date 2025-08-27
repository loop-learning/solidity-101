
// Demonstrates the use of immutable variables
contract Immutable {
    // Owner address is set once at deployment and cannot be changed
    address public immutable owner;

    constructor() {
        owner = msg.sender;
    }
}

// Demonstrates Ether units in Solidity
contract EthersWei {
    uint256 oneWei = 1 wei;
    uint256 oneGwei = 1 gwei; // 10^9 wei
    uint256 oneEther = 1 ether; // 10^18 wei
}

// Demonstrates if-else logic
contract ifelse {
    function checkvalue(uint256 x) public pure returns (string memory) {
        if (x > 100) {
            return "Greater than 100";
        } else if (x < 50) {
            return "Less than 50";
        } else {
            return "No conditions matched";
        }
    }
}

// Demonstrates for and while loops
contract loopsExamples {
    // Sums numbers from 1 to n using a for loop
    function forLoopSum(uint256 n) public pure returns (uint256) {
        uint256 sum = 0;
        for (uint256 i = 1; i <= n; i++) {
            sum += i;
        }
        return sum;
    }

    // Sums numbers from 1 to n using a while loop
    function whileLoopSum(uint256 n) public pure returns (uint256) {
        uint256 sum = 0;
        uint256 i = 1;
        while (i <= n) {
            sum += i;
            i++;
        }
        return sum;
    }
}

// Demonstrates mappings and nested mappings
contract MappingExample {
    // Maps addresses to balances
    mapping(address => uint256) public balances;

    // Updates the balance for the sender
    function updateBalance(uint256 balance) public {
        balances[msg.sender] = balance;
    }

    // Nested mapping: owner => spender => isAuthorized
    mapping(address => mapping(address => bool)) public isAuthorized;

    // Authorizes a spender for the sender
    function authorize(address spender) public {
        isAuthorized[msg.sender][spender] = true;
    }
}

// Demonstrates fixed and dynamic arrays
contract ArrayExample {
    // Fixed size array
    uint256[5] public fixedArray;

    // Dynamic array
    uint256[] public dymanicArray;

    // Adds a value to the dynamic array
    function addValue(uint256 value) public {
        dymanicArray.push(value);
    }

    // Updates a value in the fixed array
    function updatedFixedArray(uint256 value, uint256 index) public {
        fixedArray[index] = value;
    }

    // Returns the length of the dynamic array
    function lengthOfArray() public view returns (uint256) {
        return dymanicArray.length;
    }
}

// Demonstrates enums
contract EnumExamples {
    // Enum for order status
    enum Status {
        Pending, // 0
        Shipped, // 1
        Delivered, // 2
        Canceled // 3
    }

    Status public orderStatus;

    // Sets the order status
    function setStatus(Status _status) public {
        orderStatus = _status;
    }

    // Gets the current order status
    function getStatus() public view returns (Status) {
        return orderStatus;
    }

    // Checks if the order is delivered
    function isDelivered() public view returns (bool) {
        return orderStatus == Status.Delivered;
    }
}

// Demonstrates structs
contract structExample {
    // Struct for a person
    struct Person {
        string name;
        uint age;
        address wallet;
    }

    Person _person;

    constructor() {
        // Two ways to initialize a struct
        _person = Person({name: "Umar", age: 22, wallet: msg.sender});
        _person = Person("Umar", 22, msg.sender);
    }
}

// Interface for a token contract
interface IToken {
    function transfer(address to, uint256 amount) external returns (bool);
}

// Demonstrates using an interface to interact with another contract
contract TokenUser {
    function transferTokens(
        address addressToken,
        address to,
        uint256 amount
    ) public returns (bool) {
        IToken token = IToken(addressToken);
        return token.transfer(to, amount);
    }
}

// Demonstrates events
contract EventsExample {
    // Event for transfers
    event Transfer(address indexed from, address to, uint256 amount);

    mapping(address => uint256) public balances;

    // Transfers tokens and emits an event
    function transfer(address to, uint256 amount) external returns (bool) {
        balances[msg.sender] -= amount;
        balances[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }
}


