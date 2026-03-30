#!/bin/bash
# Post-installation script for Webnovel Agent Package

set -e

echo "🎉 Post-installing Webnovel Agent Package..."

# Install webnovel-mcp in development mode
echo "📦 Installing webnovel-mcp server..."
cd "$(dirname "$0")/.."
pip install -e ./src/webnovel_mcp/

# Install UI dependencies if Node.js is available
if command -v node &> /dev/null && command -v npm &> /dev/null; then
    echo "🎨 Installing UI components..."
    cd ui
    npm install
    npm run build
    cd ..
    echo "✅ UI components installed and built"
else
    echo "⚠️  Skipping UI installation - Node.js/npm not available"
fi

# Create default project structure
echo "📁 Creating default project structure..."
DEFAULT_PROJECT_DIR="$HOME/.webnovel-agent/projects/default-novel"

mkdir -p "$DEFAULT_PROJECT_DIR"
mkdir -p "$DEFAULT_PROJECT_DIR/characters"
mkdir -p "$DEFAULT_PROJECT_DIR/chapters"
mkdir -p "$DEFAULT_PROJECT_DIR/world"
mkdir -p "$DEFAULT_PROJECT_DIR/notes"
mkdir -p "$DEFAULT_PROJECT_DIR/outlines"

# Create default project configuration
cat > "$DEFAULT_PROJECT_DIR/project.json" << EOF
{
  "name": "Default Novel Project",
  "created": "$(date -Iseconds)",
  "version": "1.0.0",
  "settings": {
    "auto_save": true,
    "backup_enabled": true,
    "ai_model": "claude-3.5-sonnet",
    "writing_mode": "creative",
    "target_word_count": 80000,
    "genre": "fiction"
  },
  "structure": {
    "acts": 3,
    "chapters_per_act": 10,
    "current_chapter": 1,
    "total_chapters": 30
  }
}
EOF

# Copy templates to user directory
echo "📋 Setting up templates..."
TEMPLATE_DIR="$HOME/.webnovel-agent/templates"
mkdir -p "$TEMPLATE_DIR"

# Copy character template
cat > "$TEMPLATE_DIR/character-sheet.md" << EOF
# Character Sheet

## Basic Information
- **Name**: 
- **Age**: 
- **Gender**: 
- **Occupation**: 

## Physical Description
- **Appearance**: 
- **Clothing Style**: 
- **Notable Features**: 

## Personality
- **Key Traits**: 
- **Strengths**: 
- **Weaknesses**: 
- **Fears**: 
- **Desires**: 

## Background
- **Childhood**: 
- **Education**: 
- **Major Life Events**: 
- **Current Situation**: 

## Relationships
- **Family**: 
- **Friends**: 
- **Romantic Interests**: 
- **Enemies**: 

## Role in Story
- **Primary Function**: 
- **Character Arc**: 
- **Key Relationships**: 
- **Growth Journey**: 

## Notes
EOF

# Copy chapter template
cat > "$TEMPLATE_DIR/chapter-outline.md" << EOF
# Chapter Outline

## Chapter Information
- **Chapter Number**: 
- **Title**: 
- **Word Count Target**: 
- **POV Character**: 

## Summary
*Brief description of what happens in this chapter*

## Key Events
1. 
2. 
3. 

## Character Development
*Which characters grow or change in this chapter?*

## Plot Advancement
*How does this chapter move the overall plot forward?*

## Setting
*Where and when does this chapter take place?*

## Themes and Motifs
*What themes or symbols are present in this chapter?*

## Notes
EOF

# Copy world-building template
cat > "$TEMPLATE_DIR/world-building-sheet.md" << EOF
# World Building Sheet

## Location Information
- **Name**: 
- **Type**: (City/Forest/Kingdom/etc.)
- **Size**: 
- **Population**: 

## Geography
- **Location**: 
- **Terrain**: 
- **Climate**: 
- **Natural Resources**: 

## Culture
- **Government**: 
- **Laws**: 
- **Customs**: 
- **Religion**: 
- **Language**: 

## Economy
- **Major Industries**: 
- **Trade**: 
- **Currency**: 

## History
- **Founding**: 
- **Major Events**: 
- **Conflicts**: 
- **Alliances**: 

## Points of Interest
- **Landmarks**: 
- **Important Buildings**: 
- **Hidden Areas**: 

## Inhabitants
- **Notable Residents**: 
- **Population Demographics**: 
- **Social Structure**: 

## Connection to Story
*How does this location relate to your novel's plot and characters?*

## Notes
EOF

# Set up configuration file
echo "⚙️  Creating configuration..."
CONFIG_DIR="$HOME/.webnovel-agent"
CONFIG_FILE="$CONFIG_DIR/config.yaml"

cat > "$CONFIG_FILE" << EOF
# Webnovel Agent Configuration

version: "1.0.0"
created: "$(date -Iseconds)"

# General Settings
general:
  default_projects_path: "$HOME/.webnovel-agent/projects"
  auto_save: true
  backup_enabled: true
  backup_frequency: "daily"
  
# AI Settings
ai:
  default_model: "claude-3.5-sonnet"
  temperature: 0.7
  max_tokens: 4000
  context_window: 100k
  
# UI Settings
ui:
  theme: "auto"
  font_size: 14
  auto_save_layout: true
  show_advanced_options: false
  
# Writing Settings
writing:
  default_word_count_target: 2500
  auto_format: true
  grammar_check: true
  style_suggestions: true
  
# Privacy Settings
privacy:
  share_analytics: false
  crash_reports: true
  local_processing_only: false
  
# Development Settings (for package developers)
development:
  debug_mode: false
  verbose_logging: false
  experimental_features: false
EOF

# Create log directory and initial log
echo "📝 Setting up logging..."
LOG_DIR="$HOME/.webnovel-agent/logs"
mkdir -p "$LOG_DIR"

cat > "$LOG_DIR/installation.log" << EOF
Webnovel Agent Package Installation Log
==========================================

Installation Date: $(date)
Package Version: 1.0.0
System: $(uname -s) $(uname -m)

Components Installed:
- MCP Server: webnovel-mcp
- Skills: novel-planning, character-development, world-building, chapter-writing
- UI Components: novel-dashboard, character-editor, chapter-writer, timeline-viewer
- Templates: character-sheet, chapter-outline, world-building-sheet
- Configuration: config.yaml

Directories Created:
- $HOME/.webnovel-agent/projects
- $HOME/.webnovel-agent/templates
- $HOME/.webnovel-agent/cache
- $HOME/.webnovel-agent/logs

Next Steps:
1. Start your AI client (Claude Code, VS Code, Cursor, etc.)
2. Install the package: ap install webnovel-agent
3. Run the setup wizard: webnovel-agent setup
4. Create your first novel project

For help and documentation:
- User Guide: https://docs.webnovel-agent.com
- Community: https://discord.gg/webnovel-agent
- Issues: https://github.com/netflypsb/webnovel-free-mcp/issues
EOF

# Set permissions
chmod -R 755 "$HOME/.webnovel-agent"

echo "✅ Post-installation completed successfully!"
echo ""
echo "🎉 Webnovel Agent Package is ready to use!"
echo ""
echo "📋 Quick Start:"
echo "   1. Start your AI client"
echo "   2. Install: ap install webnovel-agent"
echo "   3. Run: webnovel-agent setup"
echo "   4. Create your first novel project"
echo ""
echo "📚 Documentation: https://docs.webnovel-agent.com"
echo "💬 Community: https://discord.gg/webnovel-agent"
echo ""
echo "🔧 Configuration file: $CONFIG_FILE"
echo "📁 Projects directory: $HOME/.webnovel-agent/projects"
