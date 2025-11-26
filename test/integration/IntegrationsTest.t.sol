// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {Interactions} from "../../script/Interactions.s.sol";

contract InteractionsTest is Test {
    FundMe interactionsFundMeContract;

    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 10 ether;
    uint256 constant GAS_PRICE = 1 gwei;

    function setUp() public {
        Interactions interaction = new Interactions();
        interactionsFundMeContract = interaction.run();
        vm.deal(USER, STARTING_BALANCE);
    }

    function testUserCanFundInteractions() public {
        vm.prank(USER);
        interactionsFundMeContract.fund{value: SEND_VALUE}();
        assert(interactionsFundMeContract.getFunder(1) == USER);
    }
}
