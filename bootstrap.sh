#!/usr/bin/env bash
set -e

echo "=== SYSTEM UPDATE ==="
sudo apt update && sudo apt upgrade -y

echo "=== BASE PACKAGES ==="
sudo apt install -y \
  curl \
  vim \
  git \
  ufw \
  ca-certificates

echo "=== DOCKER ==="
if ! command -v docker >/dev/null; then
  curl -fsSL https://get.docker.com | sudo sh
  sudo usermod -aG docker $USER
fi

echo "=== FIREWALL ==="
sudo ufw allow ssh
sudo ufw allow 8123
sudo ufw --force enable

echo "=== DONE ==="
echo "REBOOT and then continue"
