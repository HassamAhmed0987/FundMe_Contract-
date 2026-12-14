FundMe Smart Contract

A decentralized crowdfunding smart contract built with Solidity and Foundry on Ethereum.

FundMe allows users to contribute ETH to a smart contract, tracks individual contributions, and ensures that only the contract owner can withdraw the collected funds.

🚀 Features
Accept ETH contributions from any wallet.
Track individual contributions using wallet addresses.
Maintain total contributed ETH.
Allow only the contract owner to withdraw funds.
Emit events for contributions and withdrawals.
Check contract balance.
Support direct ETH transfers.
Deploy on Anvil and Sepolia testnet.
🛠️ Technologies Used
Solidity ^0.8.20
Foundry
Forge
Cast
Anvil
Ethereum
Sepolia Testnet
📁 Project Structure
text
fundme_contract/
│
├── src/
│   └── fundme_contract.sol
│
├── script/
│   └── DeployFundMe.s.sol
│
├── test/
│   └── FundMe.t.sol
│
├── lib/
│   └── forge-std/
│
├── foundry.toml
└── README.md

⚙️ Installation

Install Foundry:

bash
curl -L https://foundry.paradigm.xyz | bash
foundryup


Clone the project:

bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd fundme_contract


Install dependencies:

bash
forge install


Build the project:

bash
forge build

🧪 Run Tests

Run all tests:

bash
forge test


Run tests with detailed output:

bash
forge test -vvv


Generate gas report:

bash
forge test --gas-report

🖥️ Deploy on Anvil (Local Blockchain)

Start Anvil:

bash
anvil


Set your Anvil private key:

bash
export PRIVATE_KEY=YOUR_ANVIL_PRIVATE_KEY


Deploy contract:

bash
forge script script/DeployFundMe.s.sol:DeployFundMe \
--rpc-url http://127.0.0.1:8545 \
--broadcast


Save the deployed contract address:

bash
export CONTRACT_ADDRESS=YOUR_ANVIL_CONTRACT_ADDRESS

🌐 Deploy on Sepolia Testnet

Set environment variables:

bash
export SEPOLIA_RPC_URL=YOUR_SEPOLIA_RPC_URL
export PRIVATE_KEY=YOUR_SEPOLIA_PRIVATE_KEY


Deploy:

bash
forge script script/DeployFundMe.s.sol:DeployFundMe \
--rpc-url $SEPOLIA_RPC_URL \
--broadcast

Sepolia Deployment Details
Network: Ethereum Sepolia
Chain ID: 11155111
Contract Name: FundMe
Contract Address: 0xbE1868Ff7beCdeD9F3DBBD9ef4fE84Fd171B095A
Deployment Transaction:

0xadc8fa7bd391580a50c0311c2af5a67fb84c4b2edf5df6774e4c56f400c13b64

View Contract on Sepolia Etherscan

View Deployment Transaction

📌 Interacting with the Contract

Set your deployed contract address:

bash
export CONTRACT_ADDRESS=YOUR_CONTRACT_ADDRESS

1. Check Contract Owner
bash
cast call $CONTRACT_ADDRESS "owner()(address)" \
--rpc-url $SEPOLIA_RPC_URL

2. Check Contract Balance
bash
cast call $CONTRACT_ADDRESS "getBalance()(uint256)" \
--rpc-url $SEPOLIA_RPC_URL

3. Contribute ETH
bash
cast send $CONTRACT_ADDRESS "contribute()" \
--value 0.01ether \
--private-key $PRIVATE_KEY \
--rpc-url $SEPOLIA_RPC_URL

4. Check Individual Contribution
bash
cast call $CONTRACT_ADDRESS \
"contributions(address)(uint256)" \
$(cast wallet address --private-key $PRIVATE_KEY) \
--rpc-url $SEPOLIA_RPC_URL

5. Check Total Contributions
bash
cast call $CONTRACT_ADDRESS "totalContributed()(uint256)" \
--rpc-url $SEPOLIA_RPC_URL

6. Withdraw Funds

Only the contract owner can withdraw ETH:

bash
cast send $CONTRACT_ADDRESS "withdraw()" \
--private-key $PRIVATE_KEY \
--rpc-url $SEPOLIA_RPC_URL

7. Verify Balance After Withdrawal
bash
cast call $CONTRACT_ADDRESS "getBalance()(uint256)" \
--rpc-url $SEPOLIA_RPC_URL

🔐 Security
Only the owner can withdraw funds.
Non-owner withdrawal attempts revert.
Zero-value contributions are rejected.
ETH transfers use Solidity's low-level call mechanism.
Always test contracts on a testnet before mainnet deployment.
Never expose private keys or commit .env files to GitHub.
📚 Useful Resources
Foundry Documentation
Solidity Documentation
Remix IDE
Sepolia Etherscan
Ethereum Documentation
👨‍💻 Author

Hassam Ahmed

📄 License

This project is licensed under the MIT License.