#!/bin/bash

echo "======================================================================"
echo "                       EDITDT Installation Script             "
echo "======================================================================"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
	echo "Not found in PATH: ~/.local/bin"
	echo "export PATH=\$PATH:\$HOME/.local/bin"

	if [ -n "$ZSH_VERSION" ]; then
		echo "You are using zsh shell."
		echo "export PATH=\$PATH:\$HOME/.local/bin" >> ~/.zshrc
		echo "Added to ~/.zshrc"
	elif [ -n "$BASH_VERSION" ]; then
		echo "You are using bash shell."
		echo "export PATH=\$PATH:\$HOME/.local/bin" >> ~/.bashrc
		echo "Added to ~/.bashrc"
	else
		echo "Unknown shell. Please add the following line to your shell configuration file:"
		echo "export PATH=\$PATH:\$HOME/.local/bin"
	fi
else
	echo "~/.local/bin is already in PATH"
fi

if [ ! -d "$HOME/.config/zsh/completion" ]; then
	mkdir -p "$HOME/.config/zsh/completion"
	echo "Created directory: $HOME/.config/zsh/completion"
else
	echo "Directory already exists: $HOME/.config/zsh/completion"
fi

if [ ! -d "$HOME/.config/bash/completion" ]; then
	mkdir -p "$HOME/.config/bash/completion"
	echo "Created directory: $HOME/.config/bash/completion"
else
	echo "Directory already exists: $HOME/.config/bash/completion"
fi

if [ -f "$SCRIPT_DIR/completion/_editdt.zsh" ]; then
	cp "$SCRIPT_DIR/completion/_editdt.zsh" "$HOME/.config/zsh/completion/_editdt"
	echo "Installed zsh completion to $HOME/.config/zsh/completion/_editdt"
else
	echo "Missing zsh completion source: $SCRIPT_DIR/completion/_editdt.zsh"
fi

if [ -f "$SCRIPT_DIR/completion/_cpdt.bash" ]; then
	cp "$SCRIPT_DIR/completion/_cpdt.bash" "$HOME/.config/bash/completion/_cpdt"
	echo "Installed bash completion to $HOME/.config/bash/completion/_cpdt"
else
	echo "Missing bash completion source: $SCRIPT_DIR/completion/_cpdt.bash"
fi

if grep -q "fpath=(~/.config/zsh/completion" "$HOME/.zshrc" 2>/dev/null; then
	echo "zsh completion setup already exists in ~/.zshrc"
else
	echo "Adding zsh completion setup to ~/.zshrc..."
	# Remove old/broken entries if they exist
	sed -i '/fpath=(~\/.config\/zsh\/completion/d' "$HOME/.zshrc" 2>/dev/null || true
	sed -i '/autoload -Uz compinit/d' "$HOME/.zshrc" 2>/dev/null || true
	
	# Add proper setup
	cat >> "$HOME/.zshrc" << 'EOF'

# zsh completion
fpath=(~/.config/zsh/completion $fpath)
autoload -Uz compinit && compinit
EOF
	echo "Added zsh completion setup to ~/.zshrc"
fi

# Remove zsh completion cache to force rebuild
if [ -f "$HOME/.zcompdump" ]; then
	rm -f "$HOME/.zcompdump"*
	echo "Cleared zsh completion cache"
fi

if grep -q "source.*~/.config/bash/completion" "$HOME/.bashrc" 2>/dev/null; then
	echo "bash completion setup already exists in ~/.bashrc"
else
	echo "Adding bash completion setup to ~/.bashrc..."
	echo "" >> "$HOME/.bashrc"
	echo "# bash completion" >> "$HOME/.bashrc"
	echo "if [ -d ~/.config/bash/completion ]; then" >> "$HOME/.bashrc"
	echo "    for file in ~/.config/bash/completion/*; do" >> "$HOME/.bashrc"
	echo "        [ -f \"\$file\" ] && source \"\$file\"" >> "$HOME/.bashrc"
	echo "    done" >> "$HOME/.bashrc"
	echo "fi" >> "$HOME/.bashrc"
	echo "Added bash completion setup to ~/.bashrc"
fi

if [ -f "$SCRIPT_DIR/completion/_editdt.bash" ]; then
	cp "$SCRIPT_DIR/completion/_editdt.bash" "$HOME/.config/bash/completion/_editdt"
	echo "Installed bash completion to $HOME/.config/bash/completion/_editdt"
else
	echo "Missing bash completion source: $SCRIPT_DIR/completion/_editdt.bash"
fi


if [ -f "$SCRIPT_DIR/editdt" ]; then
	cp "$SCRIPT_DIR/editdt" "$HOME/.local/bin/editdt"
	chmod +x "$HOME/.local/bin/editdt"
	echo "Installed editdt script to $HOME/.local/bin/editdt"
else
	echo "Missing editdt script source: $SCRIPT_DIR/editdt"
fi

echo ""
echo "======================================================================"
echo "                       EDITDT Installation Complete               "
echo "======================================================================"