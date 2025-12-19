// SPDX-License-Identifier: GPL-3.0-or-later

pragma solidity 0.8.29;

import {
    OwnableUpgradeable
} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import {
    PausableUpgradeable
} from "@openzeppelin/contracts-upgradeable/utils/PausableUpgradeable.sol";
import {
    ReentrancyGuard
} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
import {
    MessageHashUtils
} from "@openzeppelin/contracts/utils/cryptography/MessageHashUtils.sol";

import {GuardErrors} from "./errors/GuardErrors.sol";
import {GuardTypes} from "./types/GuardTypes.sol";
import {GuardEvents} from "./events/GuardEvents.sol";

contract Guard is OwnableUpgradeable, PausableUpgradeable, ReentrancyGuard {
    string public constant VERSION = "1.0.0";

    uint256 public constant REGISTER_FEE = 10_000_000;
    uint256 private counter;

    IERC20 private constant USDC =
        IERC20(0xdAC17F958D2ee523a2206206994597C13D831ec7);

    address private signer;

    mapping(uint256 => GuardTypes.Subscription) public subscriptions;

    /*//////////////////////////////////////////////////////////////
                              INITIALIZERS
    //////////////////////////////////////////////////////////////*/

    /**
     * @dev Initializes the contract.
     * @param _initialOwner The initial owner of the contract
     */
    function initialize(
        address _initialOwner,
        address _signer
    ) public initializer {
        __Ownable_init(_initialOwner);
        __Pausable_init();

        signer = _signer;
    }

    /*//////////////////////////////////////////////////////////////
                                EXTERNAL
    //////////////////////////////////////////////////////////////*/

    function createSubscription(
        GuardTypes.CreateSubscriptionParams memory _createSubscriptionParams,
        bytes memory _signature
    ) external nonReentrant whenNotPaused {
        USDC.transferFrom(_msgSender(), owner(), REGISTER_FEE);

        counter++;

        _verify(_signature);

        GuardTypes.Subscription memory newSubscription = GuardTypes
            .Subscription({
                id: counter,
                target: _createSubscriptionParams.target,
                admin: _createSubscriptionParams.admin,
                signer: _createSubscriptionParams.signer,
                active: true
            });

        subscriptions[counter] = newSubscription;

        emit GuardEvents.SubscriptionCreated(
            newSubscription.id,
            newSubscription.target,
            newSubscription.admin,
            newSubscription.signer
        );
    }

    function _verify(bytes memory _signature) internal view {
        bytes32 msgHash = keccak256(abi.encodePacked(_msgSender(), counter));

        bytes32 ethSignedMessageHash = MessageHashUtils.toEthSignedMessageHash(
            msgHash
        );

        address recoveredSigner = ECDSA.recover(
            ethSignedMessageHash,
            _signature
        );

        if (recoveredSigner != signer) {
            revert GuardErrors.Guard__InvalidSignature();
        }
    }

    /*//////////////////////////////////////////////////////////////
                                 OWNER
    //////////////////////////////////////////////////////////////*/

    /**
     * @dev Pauses the contract. Only callable by the owner.
     */
    function pause() external onlyOwner whenNotPaused {
        _pause();
    }

    /**
     * @dev Unpauses the contract. Only callable by the owner.
     */
    function unpause() external onlyOwner whenPaused {
        _unpause();
    }

    /**
     * @dev Sets a new signer address. Only callable by the owner.
     * @param _newSigner The new signer address
     */
    function setSigner(address _newSigner) external onlyOwner {
        address oldSigner = signer;
        signer = _newSigner;

        emit GuardEvents.SignerUpdated(oldSigner, _newSigner);
    }

    /**
     * @dev Fallback function to prevent receiving Ether.
     */
    receive() external payable {
        revert GuardErrors.Guard__CannotReceiveEther();
    }
}
