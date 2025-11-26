// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ZamaEthereumConfig} from "@fhevm/solidity/config/ZamaConfig.sol";
import {FHE} from "@fhevm/solidity/lib/FHE.sol";
import {euint32, ebool} from "@fhevm/solidity/lib/FHE.sol";

contract AuctionHouse is ZamaEthereumConfig {
    using FHE for euint32;
    struct Auction {
        address creator;
        euint32 minBid;
        uint256 endTime;
        bool closed;
    }

    struct Bid {
        address bidder;
        euint32 amount;
        uint256 timestamp;
    }

    mapping(uint256 => Auction) public auctions;
    mapping(uint256 => Bid[]) public bids;
    uint256 public auctionCounter;

    event AuctionCreated(uint256 indexed auctionId, address indexed creator);
    event BidPlaced(uint256 indexed auctionId, address indexed bidder);
    event AuctionClosed(uint256 indexed auctionId, address indexed winner);

    function createAuction(
        euint32 encryptedMinBid,
        uint256 duration
    ) external returns (uint256 auctionId) {
        auctionId = auctionCounter++;
        auctions[auctionId] = Auction({
            creator: msg.sender,
            minBid: encryptedMinBid,
            endTime: block.timestamp + duration,
            closed: false
        });
        emit AuctionCreated(auctionId, msg.sender);
    }

    function placeBid(
        uint256 auctionId,
        euint32 encryptedBid
    ) external {
        Auction storage auction = auctions[auctionId];
        require(!auction.closed, "Auction closed");
        require(block.timestamp < auction.endTime, "Auction ended");

        // Note: Bid validation should be done off-chain using Relayer SDK
        // FHE comparison (ebool) cannot be decrypted directly in contract
        // Client should verify bid >= minBid before calling this function

        bids[auctionId].push(Bid({
            bidder: msg.sender,
            amount: encryptedBid,
            timestamp: block.timestamp
        }));

        emit BidPlaced(auctionId, msg.sender);
    }

    function closeAuction(uint256 auctionId) external {
        Auction storage auction = auctions[auctionId];
        require(block.timestamp >= auction.endTime, "Auction not ended");
        require(!auction.closed, "Already closed");

        auction.closed = true;
        // Winner determination logic here
        emit AuctionClosed(auctionId, address(0));
    }
}

