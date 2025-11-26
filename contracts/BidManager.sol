// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint32} from "@fhevm/solidity/lib/FHE.sol";

/**
 * @title BidManager
 * @notice Contract for encrypted bid storage
 */
contract BidManager is ZamaEthereumConfig {
    using FHE for euint32;

    struct Bid {
        uint256 auctionId;
        address bidder;
        euint32 amount;
        uint256 timestamp;
        bool revealed;
    }

    mapping(uint256 => mapping(uint256 => Bid)) public bids; // auctionId => bidId => Bid
    mapping(uint256 => uint256) public bidCount; // auctionId => count
    mapping(uint256 => uint256[]) public auctionBids; // auctionId => bidIds[]

    event BidStored(uint256 indexed auctionId, uint256 indexed bidId, address bidder);
    event BidRevealed(uint256 indexed auctionId, uint256 indexed bidId);

    /**
     * @notice Store an encrypted bid
     * @param auctionId The auction ID
     * @param encryptedAmount The encrypted bid amount
     * @return bidId The ID of the stored bid
     */
    function storeBid(
        uint256 auctionId,
        euint32 encryptedAmount
    ) external returns (uint256 bidId) {
        bidId = bidCount[auctionId]++;
        
        bids[auctionId][bidId] = Bid({
            auctionId: auctionId,
            bidder: msg.sender,
            amount: encryptedAmount,
            timestamp: block.timestamp,
            revealed: false
        });
        
        auctionBids[auctionId].push(bidId);
        
        emit BidStored(auctionId, bidId, msg.sender);
    }

    /**
     * @notice Get bid count for an auction
     * @param auctionId The auction ID
     * @return count The number of bids
     */
    function getBidCount(uint256 auctionId) external view returns (uint256 count) {
        return bidCount[auctionId];
    }

    /**
     * @notice Get bid IDs for an auction
     * @param auctionId The auction ID
     * @return bidIds Array of bid IDs
     */
    function getAuctionBids(uint256 auctionId) external view returns (uint256[] memory bidIds) {
        return auctionBids[auctionId];
    }

    /**
     * @notice Mark a bid as revealed
     * @param auctionId The auction ID
     * @param bidId The bid ID
     */
    function revealBid(uint256 auctionId, uint256 bidId) external {
        Bid storage bid = bids[auctionId][bidId];
        require(!bid.revealed, "Bid already revealed");
        bid.revealed = true;
        emit BidRevealed(auctionId, bidId);
    }
}


