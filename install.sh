#Code to install VS CODE

#!/bin/bash
set -e

echo "Installing VS Code dependencies..."
sudo apt update
sudo apt install -y wget gpg

echo "Adding Microsoft signing key..."
wget -qO- https://packages.microsoft.com/keys/microsoft.asc |
    sudo gpg --dearmor --yes -o /usr/share/keyrings/microsoft.gpg

echo "Adding VS Code repository..."
echo "Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64,arm64
Signed-By: /usr/share/keyrings/microsoft.gpg" |
    sudo tee /etc/apt/sources.list.d/vscode.sources > /dev/null

echo "Installing VS Code..."
sudo apt update
sudo apt install -y code

echo "Installation completed!"
code --version

