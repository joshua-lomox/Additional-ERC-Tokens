// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol";

/// @notice Underlying ERC20 token (GOLD)
contract MockGold is ERC20 {
    constructor() ERC20("Mock Gold", "GOLD") {
        // Mint 1,000,000 GOLD to the deployer
        _mint(msg.sender, 1_000_000 * 10 ** decimals());
    }
}

/// @notice ERC4626 vault that accepts GOLD and mints vault shares (vGOLD)
contract SimpleGoldVault is ERC4626 {
    constructor(IERC20 asset_)
        ERC4626(asset_)                  // set the underlying asset (GOLD token address)
        ERC20("Vault Gold Shares", "vGOLD") // vault share token name/symbol
    {}
}