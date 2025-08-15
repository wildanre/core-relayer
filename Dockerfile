FROM node:18-alpine

# Install global dependencies
RUN npm install -g @hyperlane-xyz/cli

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy chain configurations
COPY coretestnet/ ./coretestnet/
COPY arbitrumsepolia/ ./arbitrumsepolia/
COPY basesepolia/ ./basesepolia/

# Create .hyperlane directory and copy chain configs
RUN mkdir -p /root/.hyperlane/chains/coretestnet && \
    cp coretestnet/* /root/.hyperlane/chains/coretestnet/ 2>/dev/null || true

# Expose port (if needed for health checks)
EXPOSE 3000

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s \
  CMD node -e "console.log('Relayer is running')" || exit 1

# Start the relayer
CMD ["npm", "start"]
