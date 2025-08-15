#!/bin/bash

# Setup Hyperlane chains in container
mkdir -p ~/.hyperlane/chains/coretestnet
cp -r /app/coretestnet/* ~/.hyperlane/chains/coretestnet/ 2>/dev/null || true

# Start the relayer
echo "Starting Hyperlane Relayer..."
echo "Chains: coretestnet, arbitrumsepolia, basesepolia"

exec hyperlane relayer --chains coretestnet,arbitrumsepolia,basesepolia
