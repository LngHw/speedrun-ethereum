// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "./DEX.sol";

/// Test helper only, never deployed: buys tokens again while DEX.withdraw() is paying it
contract ReentrantLP {
    DEX private immutable dex;
    bool private withdrawing;
    uint256 public bought;

    constructor(DEX _dex) payable {
        dex = _dex;
        _dex.token().approve(address(_dex), type(uint256).max);
    }

    function attack(uint256 ethAmount) external {
        dex.deposit{ value: ethAmount }();
        withdrawing = true;
        dex.withdraw(ethAmount);
    }

    receive() external payable {
        if (!withdrawing) return;
        withdrawing = false;
        bought = dex.ethToToken{ value: 1 ether }();
    }
}
