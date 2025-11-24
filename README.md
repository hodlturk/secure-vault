# Secure Ether Vault 🛡️

A Solidity smart contract that implements a secure vault for depositing and withdrawing Ether. This project demonstrates best practices in smart contract security, specifically focusing on the **Checks-Effects-Interactions** pattern and **Reentrancy Protection**.

## Features
- **Secure Deposits:** Users can safely deposit ETH into the vault.
- **Reentrancy Guard:** Custom modifier to prevent reentrancy attacks during withdrawals.
- **State Management:** Uses `mapping` to track individual user balances.
- **Event Logging:** Emits `Deposit` and `Withdrawal` events for off-chain tracking.

## Technical Details
- **Language:** Solidity ^0.8.0
- **Security Pattern:** Checks-Effects-Interactions
- **Vulnerability Mitigation:** Reentrancy (via `noReentrant` modifier)

## How to Deploy (Remix IDE)
1.  Go to [Remix IDE](https://remix.ethereum.org/).
2.  Create a new file named `SecureVault.sol`.
3.  Copy the code from this repository.
4.  Compile the contract (Ctrl+S).
5.  Deploy to the "Remix VM (Cancun)" environment.
6.  Test `deposit` and `withdraw` functions.

## License
MIT
