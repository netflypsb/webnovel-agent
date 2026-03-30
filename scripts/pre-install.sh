#!/bin/bash
# Pre-installation script for Webnovel Agent Package

set -e

echo "🚀 Pre-installing Webnovel Agent Package..."

# Check Python version
python_version=$(python3 --version 2>&1 | cut -d' ' -f2)
required_version="3.10"

if [ "$(printf '%s\n' "$required_version" "$python_version" | sort -V | head -n1)" != "$required_version" ]; then
    echo "❌ Python $required_version or higher required. Found: $python_version"
    exit 1
fi

echo "✅ Python version check passed: $python_version"

# Check Node.js version
if command -v node &> /dev/null; then
    node_version=$(node --version 2>&1 | sed 's/v//')
    required_node="18.0"
    
    if [ "$(printf '%s\n' "$required_node" "$node_version" | sort -V | head -n1)" != "$required_node" ]; then
        echo "⚠️  Node.js $required_node or higher recommended for UI components. Found: $node_version"
        echo "   UI components will be disabled without Node.js"
    else
        echo "✅ Node.js version check passed: $node_version"
    fi
else
    echo "⚠️  Node.js not found. UI components will be disabled"
fi

# Check for existing webnovel-mcp installation
if python3 -c "import webnovel_mcp" 2>/dev/null; then
    echo "⚠️  Existing webnovel-mcp installation detected"
    echo "   This may cause conflicts with the packaged version"
    
    read -p "Do you want to uninstall the existing version? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "🗑️  Uninstalling existing webnovel-mcp..."
        pip uninstall -y webnovel-mcp || true
    fi
fi

# Create necessary directories
echo "📁 Creating package directories..."
mkdir -p "$HOME/.webnovel-agent/projects"
mkdir -p "$HOME/.webnovel-agent/templates"
mkdir -p "$HOME/.webnovel-agent/cache"
mkdir -p "$HOME/.webnovel-agent/logs"

# Check permissions
echo "🔐 Checking permissions..."
if [ ! -w "$HOME" ]; then
    echo "❌ No write permission to home directory"
    exit 1
fi

# Check for required system commands
required_commands=("git" "python3")
optional_commands=("node" "npm")

for cmd in "${required_commands[@]}"; do
    if command -v "$cmd" &> /dev/null; then
        echo "✅ $cmd is available"
    else
        echo "❌ Required command '$cmd' not found"
        exit 1
    fi
done

for cmd in "${optional_commands[@]}"; do
    if command -v "$cmd" &> /dev/null; then
        echo "✅ $cmd is available"
    else
        echo "⚠️  Optional command '$cmd' not found"
    fi
done

# Check network connectivity for AI services
echo "🌐 Checking network connectivity..."
if curl -s --max-time 5 "https://api.anthropic.com" > /dev/null; then
    echo "✅ Anthropic API reachable"
else
    echo "⚠️  Cannot reach Anthropic API - check internet connection"
fi

# Display system information
echo "📊 System Information:"
echo "   OS: $(uname -s)"
echo "   Architecture: $(uname -m)"
echo "   Python: $python_version"
if command -v node &> /dev/null; then
    echo "   Node.js: $node_version"
fi

echo "✅ Pre-installation checks completed successfully!"
echo "🎉 Ready to install Webnovel Agent Package"
