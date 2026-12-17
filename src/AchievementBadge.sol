// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC1155/ERC1155.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract AchievementBadge is ERC1155, Ownable {
    uint256 public constant STREAK_7 = 1;
    uint256 public constant STREAK_30 = 2;
    uint256 public constant STREAK_90 = 3;

    constructor(address initialOwner, string memory uri_)
        ERC1155(uri_)
        Ownable(initialOwner)
    {}

    function mint(address to, uint256 tier) external onlyOwner {
        require(balanceOf(to, tier) == 0, "Achievement: already claimed");
        _mint(to, tier, 1, "");
    }

    function setURI(string memory newuri) external onlyOwner {
        _setURI(newuri);
    }

    // Soulbound: hanya izinkan mint (from == 0) dan burn (to == 0).
    function _update(
        address from,
        address to,
        uint256[] memory ids,
        uint256[] memory values
    ) internal override {
        require(
            from == address(0) || to == address(0),
            "Achievement: non-transferable"
        );
        super._update(from, to, ids, values);
    }
}
