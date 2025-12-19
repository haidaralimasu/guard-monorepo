// SPDX-License-Identifier: MIT

pragma solidity 0.8.29;

library GuardTypes {
    struct Subscription {
        uint256 id;
        address target;
        address admin;
        address signer;
        bool active;
    }

    struct CreateSubscriptionParams {
        address target;
        address admin;
        address signer;
    }
}
