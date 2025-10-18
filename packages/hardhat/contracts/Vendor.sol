pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/access/Ownable.sol";

import "./YourToken.sol";

import "hardhat/console.sol";

contract Vendor is Ownable {
    event BuyTokens(address buyer, uint256 amountOfETH, uint256 amountOfTokens);

    YourToken public yourToken;

    constructor(address tokenAddress) Ownable(msg.sender) {
        yourToken = YourToken(tokenAddress); // a reference to the YourToken contract
    }

    uint256 public constant tokensPerEth = 100;

    modifier greaterThanZero(uint256 _amount) {
        require(_amount > 0, "Amount must be greater than zero");
        _;
    }

    // ToDo: create a payable buyTokens() function:
    function buyTokens() external payable greaterThanZero(msg.value) {
        uint256 tokenAmount = msg.value * tokensPerEth;
        require(tokenAmount <= yourToken.balanceOf(address(this)), "Vendor contract has insufficient tokens");
        yourToken.transfer(msg.sender, tokenAmount);
        emit BuyTokens(msg.sender, msg.value, tokenAmount);
    }

    // ToDo: create a withdraw() function that lets the owner withdraw ETH
    function withdraw() external onlyOwner {
        payable(owner()).transfer(address(this).balance);
    }

    // ToDo: create a sellTokens(uint256 _amount) function:
    event SellTokens(address seller, uint256 amountOfTokens, uint256 amountOfETH);

    function sellTokens(uint256 _amount) external greaterThanZero(_amount) {
        uint256 etherAmount = _amount / tokensPerEth;
        require(address(this).balance >= etherAmount, "Vendor has insufficient ETH");

        bool sent = yourToken.transferFrom(msg.sender, address(this), _amount);
        require(sent, "Token transfer failed");
        payable(msg.sender).transfer(etherAmount);
        emit SellTokens(msg.sender, _amount, etherAmount);
    }
}
