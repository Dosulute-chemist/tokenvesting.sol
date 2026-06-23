#  Token Vesting Smart Contract

## Overview
This project is a Solidity-based Token Vesting smart contract that locks ERC-20 tokens and releases them gradually over time.

It is designed for teams, investors, advisors, and ecosystem contributors to ensure tokens are distributed fairly over a fixed schedule instead of being released all at once.

---

##  Features
- Time-based token vesting
-  Optional cliff period
- Linear vesting mechanism
-  Beneficiary-based allocation
- ERC-20 token support
-  Secure withdrawal system

---

##  How It Works
1. The owner deposits tokens into the contract.
2. A beneficiary address is assigned.
3. A vesting schedule is set:
   - Start time
   - Cliff duration (optional)
   - Total vesting duration
4. Tokens unlock gradually over time.
5. Beneficiary calls `release()` to claim unlocked tokens.

---

## Vesting Logic

### Before Cliff
No tokens are available for withdrawal:
```solidity
if (block.timestamp < cliff) {
    return 0;
}
