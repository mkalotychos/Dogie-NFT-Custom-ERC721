# Foundry NFT Project

A simple NFT (Non-Fungible Token) project built with Foundry that demonstrates how to create, deploy, and interact with ERC721 tokens on Ethereum.

## Table of Contents
- [About](#about)
- [Features](#features)
- [Getting Started](#getting-started)
- [Usage](#usage)
- [Smart Contracts](#smart-contracts)
- [Testing](#testing)
- [Deployment](#deployment)
- [Interactions](#interactions)
- [Project Structure](#project-structure)

## About

This project implements a basic NFT smart contract called `BasicNft` that allows users to mint NFTs with custom metadata URIs. The contract inherits from OpenZeppelin's ERC721 implementation and follows best practices for NFT development.

## Features

- ✅ **ERC721 Compliant**: Full implementation of the ERC721 standard
- ✅ **Custom Metadata**: Each NFT can have its own unique metadata URI (IPFS supported)
- ✅ **Safe Minting**: Uses `_safeMint` to ensure recipient can receive NFTs
- ✅ **Auto-incrementing Token IDs**: Tokens are automatically numbered starting from 0
- ✅ **Deployment Scripts**: Ready-to-use scripts for deploying to any network
- ✅ **Interaction Scripts**: Scripts for minting NFTs after deployment
- ✅ **Comprehensive Tests**: Full test coverage using Foundry's testing framework
- ✅ **Makefile Commands**: Easy-to-use commands for common operations

## Getting Started

### Prerequisites

- [Git](https://git-scm.com/)
- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- A wallet with testnet ETH (for Sepolia deployment)
- [Alchemy](https://www.alchemy.com/) or [Infura](https://infura.io/) API key (for testnet deployment)

### Installation

1. Clone the repository:
```bash
git clone <your-repo-url>
cd foundry-nft
```

2. Install dependencies:
```bash
make install
```

Or manually:
```bash
forge install cyfrin/foundry-devops@0.2.2 --no-commit
forge install foundry-rs/forge-std@v1.8.2 --no-commit
forge install openzeppelin/openzeppelin-contracts@v5.0.2 --no-commit
```

3. Build the project:
```bash
make build
```

## Usage

### Environment Setup

Create a `.env` file in the root directory:

```bash
# RPC URL for Sepolia testnet
SEPOLIA_RPC_URL=https://eth-sepolia.g.alchemy.com/v2/YOUR_ALCHEMY_KEY_HERE

# Your wallet private key (NEVER share this!)
PRIVATE_KEY=your_private_key_here

# Etherscan API key for contract verification
ETHERSCAN_API_KEY=your_etherscan_api_key_here
```

⚠️ **Security Note**: Never commit your `.env` file or share your private keys!

## Smart Contracts

### BasicNft.sol

The main NFT contract with the following features:

- **Name**: Dogie
- **Symbol**: DOG
- **Functions**:
  - `mintNft(string memory tokenUri)`: Mint a new NFT with custom metadata
  - `tokenURI(uint256 tokenId)`: Get the metadata URI for a specific token

```solidity
// Example usage in Solidity
BasicNft nft = BasicNft(nftAddress);
nft.mintNft("ipfs://your-metadata-uri");
```

## Testing

The project includes comprehensive tests covering:
- Contract deployment and initialization
- NFT name and symbol verification
- Minting functionality
- Token URI storage and retrieval
- Token counter incrementation
- Ownership verification
- Multiple users minting
- Different token URIs

### Run Tests

```bash
# Run all tests
make test

# Or using forge directly
forge test

# Run tests with verbosity
forge test -vv

# Run specific test
forge test --match-test testCanMintAndHaveBalance
```

### Test Coverage

```bash
forge coverage
```

## Deployment

### Local Deployment (Anvil)

1. Start a local Anvil node:
```bash
make anvil
```

2. In a new terminal, deploy the contract:
```bash
make deploy
```

### Testnet Deployment (Sepolia)

1. Make sure your `.env` file is configured with:
   - Sepolia RPC URL
   - Private key with testnet ETH
   - Etherscan API key

2. Deploy to Sepolia:
```bash
make deploy ARGS="--network sepolia"
```

The contract will be automatically verified on Etherscan!

## Interactions

### Mint an NFT

After deploying, you can mint NFTs using the interaction script:

**Local (Anvil):**
```bash
make mint
```

**Sepolia:**
```bash
make mint ARGS="--network sepolia"
```

The script automatically:
1. Finds your most recently deployed BasicNft contract
2. Mints an NFT with a default Pug image IPFS URI
3. Sends the NFT to your address

### Manual Interaction with Cast

You can also interact directly using Foundry's `cast` tool:

```bash
# Get NFT name
cast call <CONTRACT_ADDRESS> "name()" --rpc-url $SEPOLIA_RPC_URL

# Get NFT symbol
cast call <CONTRACT_ADDRESS> "symbol()" --rpc-url $SEPOLIA_RPC_URL

# Mint an NFT
cast send <CONTRACT_ADDRESS> "mintNft(string)" "ipfs://your-uri" \
  --rpc-url $SEPOLIA_RPC_URL \
  --private-key $PRIVATE_KEY

# Get token URI
cast call <CONTRACT_ADDRESS> "tokenURI(uint256)" 0 --rpc-url $SEPOLIA_RPC_URL

# Check balance
cast call <CONTRACT_ADDRESS> "balanceOf(address)" <YOUR_ADDRESS> --rpc-url $SEPOLIA_RPC_URL
```

## Project Structure

```
foundry-nft/
├── script/
│   ├── DeployBasicNft.s.sol    # Deployment script
│   └── Interactions.s.sol       # Minting and interaction scripts
├── src/
│   └── BasicNft.sol             # Main NFT contract
├── test/
│   └── BasicNftTest.t.sol       # Comprehensive test suite
├── lib/
│   ├── forge-std/               # Foundry standard library
│   ├── foundry-devops/          # DevOps tools for deployment tracking
│   └── openzeppelin-contracts/  # OpenZeppelin contracts
├── img/
│   └── pug.png                  # Sample NFT image
├── .env                         # Environment variables (not committed)
├── .gitignore                   # Git ignore rules
├── foundry.toml                 # Foundry configuration
├── Makefile                     # Common commands
└── README.md                    # This file
```

## Makefile Commands

The project includes a Makefile with convenient commands:

```bash
# Build the project
make build

# Run tests
make test

# Format code
make format

# Start local Anvil node
make anvil

# Deploy to local/testnet
make deploy
make deploy ARGS="--network sepolia"

# Mint NFT
make mint
make mint ARGS="--network sepolia"

# Clean build artifacts
make clean

# Install dependencies
make install
```

## Configuration

### foundry.toml

Key configurations:
- **Solidity Version**: ^0.8.20
- **Optimizer**: Enabled
- **Remappings**: OpenZeppelin contracts
- **FFI**: Enabled for foundry-devops
- **FS Permissions**: Read access to broadcast directory for deployment tracking

## IPFS and Metadata

NFT metadata should follow the ERC721 metadata standard:

```json
{
  "name": "Dogie #0",
  "description": "An adorable pug NFT",
  "image": "ipfs://QmYourImageHash",
  "attributes": [
    {
      "trait_type": "Breed",
      "value": "Pug"
    }
  ]
}
```

Upload your metadata to IPFS and use the URI when minting.

## Security Considerations

- ✅ Contract uses OpenZeppelin's audited implementations
- ✅ Safe minting prevents accidental burns
- ✅ `.env` file is gitignored
- ✅ Proper access controls in place
- ⚠️ **Always keep your private keys secure**
- ⚠️ **Never commit sensitive data to version control**

## Troubleshooting

### Common Issues

**Error: "vm.readDir: the path broadcast is not allowed"**
- Solution: Already fixed in `foundry.toml` with `fs_permissions`

**Error: "a value is required for '--fork-url'"**
- Solution: Set up your `.env` file with proper RPC URLs

**Transaction reverts**
- Make sure you have enough testnet ETH
- Verify the contract is deployed to the correct network

## Resources

- [Foundry Book](https://book.getfoundry.sh/)
- [OpenZeppelin ERC721](https://docs.openzeppelin.com/contracts/4.x/erc721)
- [ERC721 Standard](https://eips.ethereum.org/EIPS/eip-721)
- [IPFS Documentation](https://docs.ipfs.tech/)
- [Cyfrin Foundry DevOps](https://github.com/Cyfrin/foundry-devops)

## License

MIT

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Author

Built with ❤️ using Foundry

---

**Happy Minting! 🎨🚀**
