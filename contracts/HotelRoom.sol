// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract HotelRoomBooking {

    address payable public owner;
    
    enum RoomStatus {
        Vacant, 
        Occupied
        }

    RoomStatus public currentStatus;

    event Occupy (address _sender, uint _value);



    constructor() {
        owner = payable (msg.sender);
        currentStatus = RoomStatus.Vacant;
    }

    modifier onlyWhileVacant() {
        require(currentStatus == RoomStatus.Vacant, "Room is currently occupied.");
        _;
    }

    modifier costs(uint _amount) {
        require(msg.value >= _amount, "Not enough ether provided.");
        _;
    }

    function bookRoom () payable public onlyWhileVacant costs(2 ether) {
        currentStatus = RoomStatus.Occupied;
        (bool _sent, ) = owner.call{value: msg.value}("");
        require(_sent);
        emit Occupy(msg.sender, msg.value);

    }


}