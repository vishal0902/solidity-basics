// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Ownable {
    address owner;

    constructor() {
        owner = msg.sender;
    }

    modifier OnlyOwner {
        require(msg.sender == owner, "you must be owner to get the secret.");
        _;
    }
}

contract SecretVault {
    string secret;

    constructor(string memory _secret) {
        secret = _secret;
    }

    function getSecret () public view returns (string memory) {
        return secret;
    }

}

contract MyContract is Ownable {
    address secretValutContractAddress;

    constructor(string memory _secret) {
        SecretVault _secretVault = new SecretVault(_secret);
        secretValutContractAddress = address (_secretVault);
        super;
    }

    function getSecret () public view OnlyOwner returns(string memory) {
        return SecretVault(secretValutContractAddress).getSecret();
    }
}
