pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

// learn more: https://docs.openzeppelin.com/contracts/4.x/erc20

contract YourToken is ERC20 {
    uint256 public constant MAX_SUPPLY = 2000 * 10 ** 18;

    constructor() ERC20("Gold", "GLD") {
        _mint(msg.sender, MAX_SUPPLY);
    }

    function tokensPerEth() public pure returns (uint256) {
        return 100;
    }
}
