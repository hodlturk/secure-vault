// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title SecureEtherVault
 * @dev A secure vault contract for depositing and withdrawing Ether.
 * Implements Reentrancy protection and Checks-Effects-Interactions pattern.
 */
contract SecureEtherVault {
    // Mapping to store user balances
    mapping(address => uint256) private balances;

    // Reentrancy Guard state variable
    bool private locked;

    // Events for logging
    event Deposit(address indexed user, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);

    // Modifier to prevent Reentrancy attacks
    modifier noReentrant() {
        require(!locked, "No re-entrancy");
        locked = true;
        _;
        locked = false;
    }

    /**
     * @dev Deposit Ether into the vault.
     */
    function deposit() external payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    /**
     * @dev Withdraw Ether from the vault.
     * @param _amount The amount of Ether to withdraw.
     */
    function withdraw(uint256 _amount) external noReentrant {
        require(_amount > 0, "Withdraw amount must be greater than 0");
        require(balances[msg.sender] >= _amount, "Insufficient balance");

        // Checks-Effects-Interactions Pattern
        // 1. Checks (above)
        // 2. Effects (update state)
        balances[msg.sender] -= _amount;

        // 3. Interactions (external call)
        (bool sent, ) = msg.sender.call{value: _amount}("");
        require(sent, "Failed to send Ether");

        emit Withdrawal(msg.sender, _amount);
    }

    /**
     * @dev Check the balance of the caller.
     */
    function getBalance() external view returns (uint256) {
        return balances[msg.sender];
    }
}
