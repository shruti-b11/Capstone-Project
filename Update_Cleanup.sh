#!/bin/bash

echo "🔄 Updating system packages..."
sudo apt update && sudo apt upgrade -y

echo "🧹 Cleaning up old packages..."
sudo apt autoremove -y && sudo apt autoclean

if [ $? -eq 0 ]; then
    echo "System update and cleanup completed successfully."
else
    echo "Update or cleanup failed!"
fi
