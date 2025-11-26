// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint32, ebool} from "@fhevm/solidity/lib/FHE.sol";

/**
 * @title WinnerSelector
 * @notice Contract for private winner determination
 */
contract WinnerSelector is ZamaEthereumConfig {
    using FHE for euint32;

    struct Winner {
        uint256 auctionId;
        uint256 winningBidId;
        address winner;
        bool determined;
    }

    mapping(uint256 => Winner) public winners; // auctionId => Winner
    address public bidManager;

    event WinnerDetermined(uint256 indexed auctionId, uint256 indexed bidId, address winner);

    constructor(address _bidManager) {
        bidManager = _bidManager;
    }

    /**
     * @notice Determine winner by comparing encrypted bids
     * @param auctionId The auction ID
     * @param bidIds Array of bid IDs to compare
     * @param encryptedBids Array of encrypted bid amounts
     * @return winningBidId The ID of the winning bid
     */
    function determineWinner(
        uint256 auctionId,
        uint256[] memory bidIds,
        euint32[] memory encryptedBids
    ) external returns (uint256 winningBidId) {
        require(bidIds.length == encryptedBids.length, "Arrays length mismatch");
        require(bidIds.length > 0, "No bids to compare");
        require(!winners[auctionId].determined, "Winner already determined");

        uint256 maxBidIndex = 0;
        euint32 maxBid = encryptedBids[0];

        // Find maximum bid homomorphically
        // Note: Actual comparison and selection should be done off-chain via Relayer SDK
        // This is a simplified version - full implementation requires off-chain decryption
        for (uint256 i = 1; i < encryptedBids.length; i++) {
            ebool isGreater = FHE.lt(maxBid, encryptedBids[i]);
            // If encryptedBids[i] > maxBid, update maxBid
            maxBid = FHE.select(isGreater, encryptedBids[i], maxBid);
            // Note: maxBidIndex should be determined off-chain after decryption
        }
        
        // For now, use first bid as placeholder - actual winner determined off-chain
        maxBidIndex = 0;

        winningBidId = bidIds[maxBidIndex];
        
        // Note: Winner address should be retrieved from BidManager
        winners[auctionId] = Winner({
            auctionId: auctionId,
            winningBidId: winningBidId,
            winner: address(0), // Will be set after decryption
            determined: true
        });

        emit WinnerDetermined(auctionId, winningBidId, address(0));
    }

    /**
     * @notice Set winner address after decryption
     * @param auctionId The auction ID
     * @param winnerAddress The address of the winner
     */
    function setWinnerAddress(uint256 auctionId, address winnerAddress) external {
        require(winners[auctionId].determined, "Winner not determined");
        winners[auctionId].winner = winnerAddress;
    }
}

