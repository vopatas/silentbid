BlindAuction - Encrypted Auction Platform
==========================================

DESCRIPTION:
Platform for conducting NFT and token auctions where bids remain encrypted until closing. Ensures fairness without revealing participant strategies.

FEATURES:
- Encrypted minimum bid creation
- Private participant bids (encrypted until closing)
- Encrypted bid comparison
- Confidential winner determination
- Public decryption after auction closes
- Private participation history

SMART CONTRACTS:
- AuctionHouse.sol - Main auction management contract
- BidManager.sol - Encrypted bid storage contract
- WinnerSelector.sol - Private winner determination contract

TECHNOLOGY:
- Zama FHEVM v0.9
- Hardhat
- React + Next.js
- ethers.js v6

INSTALLATION:
1. npm install
2. Configure .env file
3. npm run compile
4. npm run deploy

USAGE:
Create auctions with encrypted minimum bids. Participants submit encrypted bids. After closing, bids are decrypted and winner is determined.

LICENSE: MIT


