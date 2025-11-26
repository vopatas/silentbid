# BlindAuction - Encrypted Auction Platform

> **Privacy-First Auction Protocol** powered by Zama FHEVM v0.9

BlindAuction enables NFT and token auctions where bids remain encrypted until closing. Ensures fairness without revealing participant strategies.

**✅ Deployed on Sepolia Testnet** - See [CONTRACTS.md](./CONTRACTS.md) for contract addresses

---

## 🎯 Core Features

- **Encrypted Minimum Bid Creation** - Create auctions with hidden minimum bids
- **Private Participant Bids** - Bids remain encrypted until auction closes
- **Encrypted Bid Comparison** - Compare bids homomorphically without decryption
- **Confidential Winner Determination** - Select winners without revealing all bids
- **Public Decryption After Closing** - Reveal bids only when auction ends

---

## 🏗️ Architecture Overview

### Smart Contracts

| Contract | Address | Purpose |
|----------|---------|---------|
| `AuctionHouse` | `0x46a7726a8eee072724a21FC16cE08C35fa3dad0e` | Main auction management contract |

### Technology Stack

- **Blockchain**: Ethereum Sepolia (Zama Protocol)
- **FHE**: Zama FHEVM v0.9 with self-relaying decryption
- **Frontend**: React + TypeScript
- **SDK**: @zama-fhe/relayer-sdk v0.3.0+
- **Testing**: Hardhat + Chai

---

## 📦 Installation & Setup

### Prerequisites

- Node.js 18+ 
- npm or yarn
- MetaMask or compatible wallet
- Sepolia ETH for gas

### Quick Start

```bash
# Clone and install
git clone <repo-url>
cd BlindAuction
npm install

# Configure environment
cp env.template .env
# Edit .env with your keys

# Compile contracts
npm run compile

# Deploy to Sepolia
npm run deploy
```

---

## 🔐 How It Works

### 1. Creating an Auction

Creators encrypt their minimum bid using FHEVM before creating the auction.

### 2. Placing Bids

Participants submit encrypted bids. The system validates bids homomorphically without revealing values.

### 3. Closing Auction

After the auction ends, bids can be decrypted to determine the winner.

---

## 📁 Project Structure

```
BlindAuction/
├── contracts/              # Smart contracts
│   └── AuctionHouse.sol
├── scripts/                # Deployment & utilities
│   └── deploy.ts
├── tests/                  # Contract tests
└── docs/                   # Additional documentation
```

---

## 🚀 Deployment

### Environment Variables

Required variables in `.env`:

```env
SEPOLIA_RPC_URL=https://sepolia.gateway.tenderly.co
DEPLOYER_PRIVATE_KEY=your_private_key
RELAYER_URL=https://relayer.testnet.zama.org
AUCTION_HOUSE_ADDRESS=0x46a7726a8eee072724a21FC16cE08C35fa3dad0e
```

**Deployed Contract Addresses (Sepolia):**
- **AuctionHouse**: `0x46a7726a8eee072724a21FC16cE08C35fa3dad0e`

---

## 📚 API Reference

### AuctionHouse Contract (`0x46a7726a8eee072724a21FC16cE08C35fa3dad0e`)

#### `createAuction(euint32 encryptedMinBid, uint256 duration)`
Creates a new auction with encrypted minimum bid.

**Parameters:**
- `encryptedMinBid`: Encrypted minimum bid amount (euint32)
- `duration`: Auction duration in seconds (uint256)

**Returns:** `uint256` - Auction ID

#### `placeBid(uint256 auctionId, euint32 encryptedBid)`
Places an encrypted bid on an auction.

**Parameters:**
- `auctionId`: ID of the auction
- `encryptedBid`: Encrypted bid amount

**Note:** Bid validation should be done off-chain using Relayer SDK before calling this function.

#### `closeAuction(uint256 auctionId)`
Closes an auction after it ends.

**Parameters:**
- `auctionId`: ID of the auction to close

---

## 🔒 Security Considerations

- All bid amounts are encrypted using FHEVM
- Minimum bids remain private until auction closes
- Bid validation happens off-chain via Relayer SDK
- Winner determination can be done privately

---

## 📄 License

MIT License - see LICENSE file for details

---

## 🔗 Links

- [Zama Documentation](https://docs.zama.org/)
- [FHEVM GitHub](https://github.com/zama-ai/fhevm)
- [Relayer SDK](https://github.com/zama-ai/relayer-sdk)

---

**Built with ❤️ using Zama FHEVM**


