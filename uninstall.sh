#!/bin/bash

echo "======================================================"
echo "              EDITDT Uninstallation Script   "
echo "======================================================"
echo ""

if [ -f "$HOME/.local/bin/editdt" ]; then
    rm "$HOME/.local/bin/editdt"
    echo "Removed $HOME/.local/bin/editdt"
else
    echo "editdt binary not found in $HOME/.local/bin"
fi

if [ -f "$HOME/.config/zsh/completion/_editdt" ]; then
    rm "$HOME/.config/zsh/completion/_editdt"
    echo "Removed zsh completion $HOME/.config/zsh/completion/_editdt"
else
    echo "zsh completion not found"
fi

if [ -f "$HOME/.config/bash/completion/_editdt" ]; then
    rm "$HOME/.config/bash/completion/_editdt"
    echo "Removed bash completion $HOME/.config/bash/completion/_editdt"
else
    echo "bash completion not found"
fi

echo ""
echo "======================================================"
echo "              EDITDT Uninstallation Complete "
echo "======================================================"