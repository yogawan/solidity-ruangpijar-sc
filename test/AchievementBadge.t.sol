// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/AchievementBadge.sol";

contract AchievementBadgeTest is Test {
    AchievementBadge badge;
    address owner = address(this);
    address user = address(0xBEEF);
    address other = address(0xCAFE);

    function setUp() public {
        badge = new AchievementBadge(owner, "https://example.com/{id}.json");
    }

    function test_MintSucceeds() public {
        uint256 tier = badge.STREAK_7();
        badge.mint(user, tier);
        assertEq(badge.balanceOf(user, tier), 1);
    }

    function test_RevertOnDoubleMintSameTier() public {
        uint256 tier = badge.STREAK_7();
        badge.mint(user, tier);
        // tier dihitung sebelum expectRevert: badge.STREAK_7() inline di sini adalah
        // external call yang akan "memakan" slot next-call milik expectRevert duluan.
        vm.expectRevert("Achievement: already claimed");
        badge.mint(user, tier);
    }

    function test_RevertWhenNonOwnerMints() public {
        uint256 tier = badge.STREAK_7();
        vm.prank(user);
        vm.expectRevert(); // OZ v5 Ownable revert pakai custom error, bukan string
        badge.mint(user, tier);
    }

    function test_RevertOnTransfer() public {
        uint256 tier = badge.STREAK_7();
        badge.mint(user, tier);
        vm.prank(user);
        vm.expectRevert("Achievement: non-transferable");
        badge.safeTransferFrom(user, other, tier, 1, "");
    }
}
