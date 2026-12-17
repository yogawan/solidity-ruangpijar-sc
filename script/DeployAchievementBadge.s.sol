// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import "../src/AchievementBadge.sol";

contract DeployAchievementBadge is Script {
    function run() external returns (AchievementBadge) {
        address deployer = vm.envAddress("DEPLOYER_ADDRESS");
        string memory baseUri = vm.envString("BADGE_METADATA_BASE_URI");

        vm.startBroadcast();
        AchievementBadge badge = new AchievementBadge(deployer, baseUri);
        vm.stopBroadcast();

        console.log("AchievementBadge deployed at:", address(badge));
        return badge;
    }
}
