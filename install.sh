#!/bin/bash
set -e

# Automatically finds the VS Code .tar.gz file in your Downloads folder
TAR_FILE=$(find "$HOME/Downloads" -maxdepth 1 -name "code-*.tar.gz" | head -n 1)

if [ -z "$TAR_FILE" ]; then
    echo "Error: Could not find code-*.tar.gz in ~/Downloads. Please check the file path."
    exit 1
fi

echo "1. Extracting $TAR_FILE to /opt/vscode..."
sudo rm -rf /opt/vscode
sudo mkdir -p /opt/vscode
sudo tar -xzf "$TAR_FILE" -C /opt/vscode --strip-components=1

echo "2. Creating terminal command symlink..."
sudo ln -sf /opt/vscode/bin/code /usr/local/bin/code

echo "3. Creating application menu and desktop shortcuts..."
cat << 'EOF' | sudo tee /usr/share/applications/code.desktop > /dev/null
[Desktop Entry]
Name=Visual Studio Code
Comment=Code Editing. Redefined.
GenericName=Text Editor
Exec=/opt/vscode/code %F
Icon=/opt/vscode/resources/app/resources/linux/code.png
Type=Application
StartupNotify=false
StartupWMClass=Code
Categories=TextEditor;Development;IDE;
MimeType=application/x-code-workspace;
EOF

# Copy to Desktop and mark as trusted/executable
if [ -d "$HOME/Desktop" ]; then
    cp /usr/share/applications/code.desktop "$HOME/Desktop/code.desktop"
    chmod +x "$HOME/Desktop/code.desktop"
    gio set "$HOME/Desktop/code.desktop" metadata::trusted true 2>/dev/null || true
fi

# Refresh application menu cache
sudo update-desktop-database /usr/share/applications 2>/dev/null || true

echo "Done! VS Code is ready on your Desktop, Application Menu, and Terminal (via 'code')."
