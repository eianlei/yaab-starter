#!/usr/bin/env bash
# sample deployment script for YAAB
# Usage: edit the PROJECT_DIR, DEPLOY_DIR, and HOSTNAME variables to match your environment
set -euo pipefail

# Configuration
# Project and deployment directories
PROJECT_DIR="path where your yaab project is located"
DEPLOY_DIR="path where your deployment directory is located"
HOSTNAME="name of your host"

# Initialize nvm
export NVM_DIR="$HOME/.nvm"

if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
else
    echo "ERROR: nvm not found"
    exit 1
fi

# Activate Node.js
nvm use 24

# Verify pnpm
command -v pnpm >/dev/null || {
    echo "ERROR: pnpm not found"
    exit 1
}

# start deploy
echo "Deploying YAAB"
cd "$PROJECT_DIR"

echo "[1/4] Pulling changes"
git pull --ff-only

echo "[2/4] Installing dependencies"
nvm use 24
pnpm install --frozen-lockfile

echo "[3/4] Building"
pnpm build

echo "[4/4] Publishing"
if [ ! -f "$PROJECT_DIR/dist/index.html" ]; then
    echo "ERROR: dist/index.html not found" >&2
    exit 1
fi
rsync -av --delete "$PROJECT_DIR/dist/" "$DEPLOY_DIR/"

echo "YAAB deployed: $HOSTNAME"
