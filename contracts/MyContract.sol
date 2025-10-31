// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Counter {
    // uint public count = 0;
    // string public myName = 'vishal';
    // bytes32 public hisName = 'amit';
    
    struct MyStruct {
        string job;
        uint256 salary;
    }

    MyStruct public profile = MyStruct('Defi expert', 1000000);

    // uint[] public primes = [3,5];

    // struct Book {
    //     string name;
    //     string author;
    // }

    // mapping(address => mapping(uint => Book)) public MyBook;

    // function addMyBook(uint _id, string memory _bookName, string memory _authorName) public {
    //     MyBook[msg.sender][_id] = Book(_bookName, _authorName);
    // }

    // function increment () public {
    //     count++;
    // }
}