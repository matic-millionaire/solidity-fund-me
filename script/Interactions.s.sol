// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script, console} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";

contract Interactions is Script {
    uint256 constant SEND_VALUE = 1 ether;

    function init(address mostRecentDeployed) public {
        vm.startBroadcast();
        FundMe(payable(mostRecentDeployed)).fund{value: SEND_VALUE}();
        vm.stopBroadcast();
        console.log("Funded with ", SEND_VALUE, " ETH");
    }

    function run() external returns (FundMe) {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment(
            "FundMe",
            block.chainid
        );
        init(mostRecentDeployed);
        return FundMe(payable(mostRecentDeployed));
    }
}

contract WithdrawFundMe is Script {}
