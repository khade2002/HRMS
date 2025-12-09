#!/bin/bash

echo "----------------------------------------"
echo " Updating system"
echo "----------------------------------------"
sudo apt update -y && sudo apt upgrade -y


echo "----------------------------------------"
echo " Installing required packages"
echo "----------------------------------------"
sudo apt install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release


echo "----------------------------------------"
echo " Adding Docker GPG Key"
echo "----------------------------------------"
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
    sudo gpg --batch --yes --dearmor -o /etc/apt/keyrings/docker.gpg

sudo chmod a+r /etc/apt/keyrings/docker.gpg


echo "----------------------------------------"
echo " Adding Docker repo"
echo "----------------------------------------"
echo \
  "deb [arch=$(dpkg --print-architecture) \
  signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null


echo "----------------------------------------"
echo " Installing Docker Engine & Plugins"
echo "----------------------------------------"
sudo apt update -y
sudo apt install -y \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin


echo "----------------------------------------"
echo " Enabling + Starting Docker"
echo "----------------------------------------"
sudo systemctl enable docker
sudo systemctl start docker


echo "----------------------------------------"
echo " Adding current user to docker group"
echo "----------------------------------------"
sudo usermod -aG docker $USER


echo "----------------------------------------"
echo " Docker Version"
echo "----------------------------------------"
docker --version || echo "Restart terminal to apply group permissions"


echo "----------------------------------------"
echo " Docker Compose Version"
echo "----------------------------------------"
docker compose version


echo "----------------------------------------"
echo " ✅ Installation Finished!"
echo " Logout & login again so docker group applies."
echo "----------------------------------------"
