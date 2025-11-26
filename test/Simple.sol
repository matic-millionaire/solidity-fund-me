// test/Simple.sol
pragma solidity ^0.8.18;

contract Simple {
    uint256 public number;
    address public owner;

    constructor(uint256 _number, address _owner) {
        number = _number;
        owner = _owner;
    }
}
