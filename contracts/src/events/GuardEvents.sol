// SPDX-License-Identifier: MIT

pragma solidity 0.8.29;

library GuardEvents {
    event SubscriptionCreated(
        uint256 indexed id,
        address indexed target,
        address indexed admin,
        address signer
    );

    event SignerUpdated(address indexed oldSigner, address indexed newSigner);
}
