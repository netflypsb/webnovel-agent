#!/bin/bash
# Cleanup script for Webnovel Agent Package uninstallation

set -e

echo "🗑️  Cleaning up Webnovel Agent Package..."

# Ask for confirmation before removing data
read -p "Do you want to remove all user data (projects, templates, settings)? (y/N): " -n 1 -r
echo
REMOVE_DATA=false

if [[ $REPLY =~ ^[Yy]$ ]]; then
    REMOVE_DATA=true
    echo "⚠️  All user data will be removed"
else
    echo "📁 Configuration and project data will be preserved"
fi

# Stop any running processes
echo "🛑 Stopping running processes..."
pkill -f "webnovel_mcp.server" || true
pkill -f "webnovel-agent" || true

# Remove MCP server installation
echo "📦 Uninstalling webnovel-mcp server..."
pip uninstall -y webnovel-mcp || true

# Remove package installation
PACKAGE_DIR="$HOME/.ap/packages/webnovel-agent"
if [ -d "$PACKAGE_DIR" ]; then
    echo "🗑️  Removing package installation..."
    rm -rf "$PACKAGE_DIR"
fi

# Remove cache
CACHE_DIR="$HOME/.webnovel-agent/cache"
if [ -d "$CACHE_DIR" ]; then
    echo "🗑️  Clearing cache..."
    rm -rf "$CACHE_DIR"
fi

# Remove temporary files
TEMP_DIRS="/tmp/webnovel-agent-*"
for dir in $TEMP_DIRS; do
    if [ -d "$dir" ]; then
        echo "🗑️  Removing temporary files: $dir"
        rm -rf "$dir"
    fi
done

# Remove user data if confirmed
if [ "$REMOVE_DATA" = true ]; then
    echo "🗑️  Removing user data..."
    rm -rf "$HOME/.webnovel-agent"
    echo "✅ All user data removed"
else
    echo "💾 Preserving user data in $HOME/.webnovel-agent"
    
    # Create a backup of important configs
    BACKUP_DIR="$HOME/.webnovel-agent/backup-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$BACKUP_DIR"
    
    if [ -f "$HOME/.webnovel-agent/config.yaml" ]; then
        cp "$HOME/.webnovel-agent/config.yaml" "$BACKUP_DIR/"
        echo "💾 Configuration backed up to $BACKUP_DIR"
    fi
    
    # Clear cache but preserve data
    if [ -d "$HOME/.webnovel-agent/cache" ]; then
        rm -rf "$HOME/.webnovel-agent/cache"
        mkdir -p "$HOME/.webnovel-agent/cache"
    fi
    
    if [ -d "$HOME/.webnovel-agent/logs" ]; then
        rm -rf "$HOME/.webnovel-agent/logs"
        mkdir -p "$HOME/.webnovel-agent/logs"
    fi
fi

# Remove desktop entries (Linux)
if [ "$OSTYPE" = "linux-gnu" ]; then
    echo "🗑️  Removing desktop entries..."
    rm -f "$HOME/.local/share/applications/webnovel-agent.desktop"
    rm -f "$HOME/.local/share/applications/webnovel-agent-setup.desktop"
fi

# Remove from PATH (if added)
echo "🔧 Checking PATH modifications..."
SHELL_RC="$HOME/.bashrc"
if [ -f "$SHELL_RC" ]; then
    if grep -q "webnovel-agent" "$SHELL_RC"; then
        echo "🔧 Removing webnovel-agent from PATH in $SHELL_RC"
        sed -i '/webnovel-agent/d' "$SHELL_RC"
    fi
fi

# Remove from zshrc if exists
ZSH_RC="$HOME/.zshrc"
if [ -f "$ZSH_RC" ]; then
    if grep -q "webnovel-agent" "$ZSH_RC"; then
        echo "🔧 Removing webnovel-agent from PATH in $ZSH_RC"
        sed -i '/webnovel-agent/d' "$ZSH_RC"
    fi
fi

# Clean up registry entries
echo "🔧 Cleaning up package registry..."
REGISTRY_FILE="$HOME/.ap/registry.yaml"
if [ -f "$REGISTRY_FILE" ]; then
    # This would be handled by the AP CLI during uninstall
    echo "📝 Registry entries will be cleaned up by package manager"
fi

# Final cleanup check
echo "🔍 Checking for remaining files..."
REMAINING=$(find "$HOME" -name "*webnovel-agent*" 2>/dev/null || true)

if [ -n "$REMAINING" ]; then
    echo "⚠️  Some files remain:"
    echo "$REMAINING"
    echo ""
    echo "You may need to manually remove these files or they may be from other installations."
else
    echo "✅ No remaining files found"
fi

echo ""
echo "✅ Cleanup completed!"
echo ""
if [ "$REMOVE_DATA" = false ]; then
    echo "💾 Your projects and settings are preserved in:"
    echo "   $HOME/.webnovel-agent"
    echo ""
    echo "To completely remove all data, run:"
    echo "   rm -rf $HOME/.webnovel-agent"
fi
echo ""
echo "Thank you for using Webnovel Agent Package!"
