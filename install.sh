#!/bin/bash

# 1. Copy the XCompose rules
cp XCompose ~/.XCompose

# 2. Add environment variables to .profile or .bashrc
# This ensures GTK and Qt apps see the file
VARS='
export GTK_IM_MODULE=compose
export QT_IM_MODULE=compose
export XCOMPOSEFILE="$HOME/.XCompose"
'

if ! grep -q "GTK_IM_MODULE=compose" ~/.profile; then
    echo "$VARS" >> ~/.profile
    echo "Environment variables added to ~/.profile"
fi

# Apply compose key. It works only in X11 systems
setxkbmap -option "compose:rctrl"

# Add it to .bashrc so it applies to new terminals
if ! grep -q "setxkbmap -option" ~/.bashrc; then
    echo 'setxkbmap -option "compose:rctrl"' >> ~/.bashrc
fi

echo "Installation complete! Please log out and log back in to apply changes."
echo "Your Compose key will need to be set to Right Control in your System Settings."
