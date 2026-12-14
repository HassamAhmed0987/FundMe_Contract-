
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FundMe {

    address public immutable owner;

    mapping(address => uint256) public contributions;

    uint256 public totalContributed;

    event ContributionReceived(
        address indexed contributor,
        uint256 amount
    );

    event FundsWithdrawn(
        address indexed owner,
        uint256 amount
    );

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can withdraw");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // Accept ETH contributions
    function contribute() public payable {
        require(msg.value > 0, "Send some ETH");

        contributions[msg.sender] += msg.value;
        totalContributed += msg.value;

        emit ContributionReceived(msg.sender, msg.value);
    }

    // Allow direct ETH transfers too
    receive() external payable {
        contribute();
    }

    // Only owner can withdraw ETH
    function withdraw() external onlyOwner {
        uint256 amount = address(this).balance;

        require(amount > 0, "No funds available");

        (bool success, ) = payable(owner).call{value: amount}("");

        require(success, "Withdrawal failed");

        emit FundsWithdrawn(owner, amount);
    }

    // Check contract balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }

    // Check individual contribution
    function getContribution(
        address contributor
    ) external view returns (uint256) {
        return contributions[contributor];
    }
}
