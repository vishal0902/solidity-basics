// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CountEvenNumbers {
    
    uint count  = 0;

    address owner;
    
    constructor() {
        owner = msg.sender;
    }

    uint[] numbers = [1,2,3,4,5,6,7,8,9,10];
    
    function countEven() public returns (uint) {
        for(uint i = 0; i < numbers.length; i++) {
            if(isEven(numbers[i])){
                count++;
            }
        }
        return count;
    }

    function isEven(uint _number) public pure returns (bool) {
        return _number % 2 == 0 ? true : false;
    }

    function isOwner () public view returns (bool) {
        return (msg.sender == owner);
    }

}