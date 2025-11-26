import { ethers } from "hardhat";
import * as dotenv from "dotenv";

dotenv.config();

async function main() {
  const [deployer] = await ethers.getSigners();

  console.log("Deploying contracts...");
  const balance = await ethers.provider.getBalance(deployer.address);
  console.log("Account balance:", ethers.formatEther(balance), "ETH");

  // Deploy BidManager first
  console.log("\n📦 Deploying BidManager...");
  const BidManager = await ethers.getContractFactory("BidManager");
  const bidManager = await BidManager.deploy();
  await bidManager.waitForDeployment();
  const bidManagerAddress = await bidManager.getAddress();
  console.log("✅ BidManager deployed to:", bidManagerAddress);

  // Deploy WinnerSelector with BidManager address
  console.log("\n📦 Deploying WinnerSelector...");
  const WinnerSelector = await ethers.getContractFactory("WinnerSelector");
  const winnerSelector = await WinnerSelector.deploy(bidManagerAddress);
  await winnerSelector.waitForDeployment();
  const winnerSelectorAddress = await winnerSelector.getAddress();
  console.log("✅ WinnerSelector deployed to:", winnerSelectorAddress);

  // Deploy AuctionHouse
  console.log("\n📦 Deploying AuctionHouse...");
  const AuctionHouse = await ethers.getContractFactory("AuctionHouse");
  const auctionHouse = await AuctionHouse.deploy();
  await auctionHouse.waitForDeployment();
  const auctionHouseAddress = await auctionHouse.getAddress();
  console.log("✅ AuctionHouse deployed to:", auctionHouseAddress);

  // Summary
  console.log("\n" + "=".repeat(60));
  console.log("📋 Deployment Summary");
  console.log("=".repeat(60));
  console.log("BID_MANAGER:", bidManagerAddress);
  console.log("WINNER_SELECTOR:", winnerSelectorAddress);
  console.log("AUCTION_HOUSE:", auctionHouseAddress);
  console.log("=".repeat(60));

  // Save addresses to .env format
  console.log("\n💾 Add these to your .env file:");
  console.log(`BID_MANAGER_ADDRESS=${bidManagerAddress}`);
  console.log(`WINNER_SELECTOR_ADDRESS=${winnerSelectorAddress}`);
  console.log(`AUCTION_HOUSE_ADDRESS=${auctionHouseAddress}`);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
