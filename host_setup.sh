#!/usr/bin/env bash
set -e

# Docker install script for Raspberry Pi OS Lite
# Run as a regular user with sudo privileges

echo "[*] Updating system..."
sudo apt update
sudo apt full-upgrade -y

echo "[*] Installing prerequisites..."
sudo apt install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

echo "[*] Adding Docker’s official GPG key..."
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | \
    sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo "[*] Setting up Docker repository..."
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/debian \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo "[*] Updating package index..."
sudo apt update

echo "[*] Installing Docker Engine and plugins..."
sudo apt install -y \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin

echo "[*] Adding user '$USER' to the docker group..."
sudo usermod -aG docker "$USER"

echo
echo "[✔] Docker installation complete."
echo "→ Log out and back in (or reboot) so group changes take effect."
echo "→ Then test with: docker run hello-world"
