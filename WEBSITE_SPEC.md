# WEBSITE_SPEC.md - SilentBid (Blind Auction Platform)

> **NOTE:** This file is for the frontend developer. After the website is created, this file can be deleted from the repository.

## General Description

SilentBid is a blind auction platform for NFTs and tokens where bids remain encrypted until the auction closes. Ensures fairness without revealing participant strategies.

## Website Structure

### Home Page (/)

**Header:**
- Logo "SilentBid" (click → go to home)
- Navigation menu:
  - "Auctions" (click → /auctions)
  - "Create Auction" (click → /create-auction)
  - "My Bids" (click → /my-bids)
  - "Dashboard" (click → /dashboard)
- "Connect Wallet" button (top right)
  - On click: connect MetaMask/wallet
  - After connection: show wallet address (short format: 0x1234...5678)

**Hero Section:**
- Title: "Blind Auction Platform"
- Subtitle: "Bid on NFTs and tokens without revealing your strategy"
- Button "Start Bidding" (click → /auctions)

**Features:**
- Cards with icons:
  1. "Encrypted Bids" - bids remain hidden until closing
  2. "Fair Competition" - no strategy exposure
  3. "Private Minimum Bids" - minimum bids stay confidential
  4. "Secure Winner Selection" - winners determined privately

**Statistics:**
- Active Auctions count
- Total Bids (encrypted)
- Total Volume (encrypted)

### Page "Auctions" (/auctions)

**Auction List:**
- Cards for each auction:
  - Auction ID
  - Item Name/Description
  - Minimum Bid (shown as "***" - encrypted)
  - Time Remaining (countdown timer)
  - Number of Bids
  - Status (Active, Closing Soon, Ended)
  - Button "View Details" (click → modal with auction details)
  - Button "Place Bid" (click → /place-bid/[auctionId])

**Filters:**
- By Status (Active, Ended, All)
- By Category (NFT, Token, All)
- Sort by: Time Remaining, Number of Bids, Newest

**Search:**
- Search bar for auction ID or item name

### Page "Create Auction" (/create-auction)

**Form:**
- Field "Item Name" (text input)
- Field "Item Description" (textarea)
- Field "Item Type" (dropdown: NFT, Token, Other)
- Field "Token Address" (if token, address input)
- Field "Token ID" (if NFT, number input)
- Field "Minimum Bid" (number input, in ETH/USDC)
  - Validation: minimum 0.01
  - Button "Encrypt" - encrypts the minimum bid
  - Shows "Encrypted ✓" after encryption
- Field "Duration" (dropdown: 1 hour, 6 hours, 24 hours, 3 days, 7 days)
- Button "Create Auction"
  - On click: creates auction with encrypted minimum bid
  - Shows loading indicator "Creating auction..."
  - After success: notification "Auction created successfully"
  - Redirects to /auctions

### Page "Place Bid" (/place-bid/[auctionId])

**Auction Details:**
- Item information
- Current highest bid (shown as "***" - encrypted)
- Time remaining
- Your previous bid (if any, shown as "***")

**Bid Form:**
- Field "Bid Amount" (number input, in ETH/USDC)
  - Validation: must be higher than minimum bid (checked off-chain)
- Button "Encrypt Bid"
  - On click: encrypts bid amount
  - Shows "Encrypted ✓"
- Button "Submit Bid"
  - On click: submits encrypted bid to blockchain
  - Shows loading "Submitting bid..."
  - After success: notification "Bid placed successfully"
  - Redirects to /my-bids

**Warning:**
- Message: "Your bid will be encrypted and remain private until auction closes"

### Page "My Bids" (/my-bids)

**Tabs:**
- "Active Bids" (bids on active auctions)
- "Won Auctions" (auctions you won)
- "Lost Auctions" (auctions you didn't win)

**Tab "Active Bids":**
- Table of your bids:
  - Columns: Auction ID, Item, Your Bid (encrypted, button "Decrypt"), Status, Time Remaining, Actions
  - Button "View Auction" - go to auction page
  - Button "Decrypt Bid" - decrypt your bid (requires confirmation)
  - Button "Increase Bid" - place higher bid

**Tab "Won Auctions":**
- List of auctions you won
- Shows final bid amount (can be decrypted)
- Button "Claim Item" - claim the auctioned item
- Button "View Transaction" - link to Etherscan

**Tab "Lost Auctions":**
- List of auctions you didn't win
- Shows your bid (can be decrypted)
- Shows winning bid (can be decrypted after auction closes)

### Page "Dashboard" (/dashboard)

**My Statistics:**
- Cards:
  - Total Bids Placed
  - Auctions Won
  - Total Spent (encrypted, button "Decrypt")
  - Active Bids

**Recent Activity:**
- Timeline of recent bids and auction actions
- Shows encrypted amounts with decrypt option

**Auction Management** (if you created auctions):
- List of your created auctions
- Button "Close Auction" (for ended auctions)
- Button "View Results" (after closing)

## Common UI Elements

### Modal Windows

**Modal "Auction Details":**
- Auction ID
- Item Name
- Description
- Minimum Bid (encrypted, button "Decrypt")
- Current Highest Bid (encrypted)
- Number of Bids
- Time Remaining
- Button "Place Bid" - opens bid form
- Button "Close"

**Modal "Confirm Bid":**
- Warning: "Your bid will be encrypted. Continue?"
- Shows bid amount (before encryption)
- Gas Fee estimate
- Buttons: "Cancel", "Confirm & Encrypt"

**Modal "Decrypt Bid":**
- Warning: "Decrypting will reveal your bid amount. Continue?"
- Buttons: "Cancel", "Confirm Decrypt"
- After confirmation: shows decrypted amount

### Notifications

- Success: "Bid placed successfully" (green)
- Error: "Bid too low" or "Auction ended" (red)
- Info: "Auction closing in 5 minutes" (blue)

### Loading Indicators

- "Encrypting bid..." (when encrypting)
- "Submitting bid..." (when sending transaction)
- "Decrypting bid..." (when decrypting)
- "Closing auction..." (when closing)

## Navigation

- `/` - Home
- `/auctions` - Browse auctions
- `/create-auction` - Create new auction
- `/place-bid/[id]` - Place bid on auction
- `/my-bids` - My bids
- `/dashboard` - Dashboard

## Design

- Dark theme with purple/blue accents
- Modern card-based layout
- Countdown timers for auctions
- Encrypted data shown as "***" or "🔒 Encrypted"
- Smooth animations for bid placement
- Responsive design for mobile

## Technical Requirements

- Web3 wallet integration (MetaMask, etc.)
- Zama FHEVM integration for encryption
- Display encrypted data as "***" or "Encrypted"
- Decryption on user request (with confirmation)
- Real-time countdown timers
- WebSocket for live auction updates (optional)

