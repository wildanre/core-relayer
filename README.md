# Hyperlane Relayer for Zeabur

This project runs a Hyperlane relayer for the following chains:
- **coretestnet** (Core Testnet)
- **arbitrumsepolia** (Arbitrum Sepolia)
- **basesepolia** (Base Sepolia)

## Deployment on Zeabur

### 1. Environment Variables
Set the following environment variables in Zeabur:

```
HYP_KEY=your_private_key_here
HYP_KEY_CORETESTNET=your_coretestnet_private_key
HYP_KEY_ARBITRUMSEPOLIA=your_arbitrumsepolia_private_key
HYP_KEY_BASESEPOLIA=your_basesepolia_private_key
```

### 2. Deploy Steps
1. Connect your GitHub repository to Zeabur
2. Create a new service
3. Select this repository
4. Zeabur will automatically detect the Dockerfile
5. Set the environment variables
6. Deploy!

### 3. Chain Configurations

#### Coretestnet
- Chain ID: 1114
- Domain ID: 1114
- RPC: https://rpc.test2.btcs.network
- Native Token: tCORE2

#### Arbitrum Sepolia
- Chain ID: 421614
- Standard Arbitrum Sepolia testnet

#### Base Sepolia
- Chain ID: 84532
- Standard Base Sepolia testnet

## Local Development

```bash
# Install dependencies
npm install

# Copy environment variables
cp .env.example .env
# Edit .env with your private keys

# Run locally
npm start
```

## Security Notes

⚠️ **Important**: Only use testnet private keys. Never use mainnet private keys or keys with real funds.

## Monitoring

The relayer will output logs showing:
- Detected messages
- Relay attempts
- Success/failure status

Check Zeabur logs for monitoring the relayer status.
