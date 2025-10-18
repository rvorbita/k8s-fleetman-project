#!/bin/bash
# -------------------------------------------------------------------
# Script: install-eks-tools.sh
# Purpose: Install AWS CLI, kubectl, and eksctl on Amazon EC2
# Works on: Amazon Linux 2 and Ubuntu
# Author: Raymart
# -------------------------------------------------------------------

exec > >(tee /var/log/user-data.log | logger -t user-data -s 2>/dev/console) 2>&1
set -euxo pipefail

echo "======================================="
echo " Installing AWS CLI, kubectl, eksctl..."
echo "======================================="

# Wait for networking (important for curl/yum)
sleep 120

# Detect OS
if [ -f /etc/os-release ]; then
  . /etc/os-release
  OS=$ID
else
  echo "Cannot detect OS. Exiting."
  exit 1
fi

# Update packages
echo "Updating system packages..."
if [[ "$OS" == "amzn" ]]; then
  yum update -y
  yum install -y unzip curl tar
elif [[ "$OS" == "ubuntu" ]]; then
  apt-get update -y
  apt-get install -y unzip curl tar
else
  echo "⚠️ Unsupported OS: $OS"
  exit 1
fi

# Install AWS CLI
echo "Installing AWS CLI v2..."
curl -s "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip -q awscliv2.zip
sudo ./aws/install
rm -rf aws awscliv2.zip
aws --version

# Install kubectl
echo "Installing kubectl..."
K8S_VERSION=$(curl -s https://storage.googleapis.com/kubernetes-release/release/stable.txt)
curl -o kubectl "https://storage.googleapis.com/kubernetes-release/release/${K8S_VERSION}/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
kubectl version --client --short || true


# Install eksctl
echo "Installing eksctl..."
curl -sL "https://github.com/weaveworks/eksctl/releases/latest/download/eksctl_$(uname -s)_amd64.tar.gz" | tar xz -C /tmp
sudo mv /tmp/eksctl /usr/local/bin/
eksctl version || true

echo "======================================="
echo "Installation Complete!"
echo "======================================="
