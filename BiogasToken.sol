// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BiogasToken is ERC20, Ownable {

    uint256 public constant TOTAL_SUPPLY = 1_000_000_000 * 10**18;

    constructor(address initialOwner)
        ERC20("Biogas Token", "BIOGAS")
        Ownable(initialOwner)
    {
        _mint(initialOwner, TOTAL_SUPPLY);
    }

    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }
}