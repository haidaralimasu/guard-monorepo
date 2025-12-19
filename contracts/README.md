# Guard Contract

A Foundry-based smart contract project implementing a subscription-based guard system with signature verification.

## Overview

The Guard contract is an upgradeable smart contract that manages subscriptions with USDC payment requirements and signature-based authentication.

## Features

- Upgradeable contract architecture (UUPS)
- Subscription creation with signature verification
- USDC payment integration
- Pausable functionality
- Reentrancy protection
- Owner-controlled signer management

## Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Solidity 0.8.29

## Installation

```bash
forge install
```

## Build

```bash
forge build
```

## Test

```bash
forge test
```

## Contract Details

- **Version**: 1.0.0
- **Registration Fee**: 10,000,000 USDC (6 decimals)
- **License**: GPL-3.0-or-later

## Dependencies

- OpenZeppelin Contracts (Upgradeable)
- OpenZeppelin Foundry Upgrades
- Forge Standard Library
