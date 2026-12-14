
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/fundme_contract.sol";

contract DeployFundMe is Script {

    function run() external returns (FundMe) {

        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        FundMe fundMe = new FundMe();

        vm.stopBroadcast();

        return fundMe;
    }
}
