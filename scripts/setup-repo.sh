#!/bin/bash
# Setup script for Webnovel Agent Package
# This script sets up the proper repository structure with source references

set -e

echo "🔧 Setting up Webnovel Agent Package repository..."

# Check if we're in the right directory
if [ ! -f ".ap/manifest.yaml" ]; then
    echo "❌ Error: Run this script from the webnovel-agent root directory"
    exit 1
fi

# Initialize git submodules for webnovel-free-mcp source
echo "📦 Adding webnovel-free-mcp as git submodule..."
git submodule add https://github.com/netflypsb/webnovel-free-mcp src/webnovel-mcp

# Initialize and update the submodule
echo "🔄 Initializing submodule..."
git submodule init
git submodule update --init --recursive

# Check out the main branch
echo "📋 Checking out main branch of submodule..."
cd src/webnovel-mcp
git checkout main
cd ..

# Update the manifest to use the submodule
echo "📝 Updating package manifest..."
cat > .ap/manifest.yaml << 'EOF'
apiVersion: ap/v1
kind: AgentPackage
metadata:
  name: webnovel-agent
  version: 1.0.0
  description: "Complete webnovel writing and management system with AI-powered assistance"
  author: "Webnovel MCP Team"
  license: MIT
  homepage: "https://github.com/netflypsb/webnovel-agent"

# Source Code References
sources:
  mcp_server:
    type: git_submodule
    repository: https://github.com/netflypsb/webnovel-free-mcp
    path: src/webnovel-mcp
    version: main
    description: "Core MCP server for webnovel project management"

# Universal Capability Declaration
capabilities:
  mcp_servers:
    - name: webnovel-mcp
      version: 1.0.0
      description: "Core webnovel project management server"
      transport: stdio
      command: ["python", "-m", "webnovel_mcp.server"]
      source_ref: mcp_server
      working_directory: "src/webnovel-mcp"
      
  skills:
    - name: novel-planning
      description: "Strategic novel planning and outlining with AI assistance"
      framework: anthropic-skills
      category: writing
      
    - name: character-development
      description: "Deep character creation and development tools"
      framework: anthropic-skills
      category: writing
      
    - name: world-building
      description: "Comprehensive world-building and lore management"
      framework: anthropic-skills
      category: writing
      
    - name: chapter-writing
      description: "AI-assisted chapter writing with context awareness"
      framework: anthropic-skills
      category: writing
      
  agents:
    - name: writing-assistant
      type: specialist
      framework: mcp
      description: "Specialized agent for novel writing assistance"
      capabilities: ["character_creation", "plot_development", "dialogue"]
      
    - name: editor-agent
      type: specialist
      framework: mcp
      description: "Editor agent for content review and improvement"
      capabilities: ["grammar_check", "style_analysis", "continuity"]
      
  subagents:
    - name: researcher
      permissions: ["read", "search"]
      tools: ["web_search", "fact_check", "reference_lookup"]
      
    - name: formatter
      permissions: ["read", "suggest"]
      tools: ["text_formatting", "style_guide"]
      
  prompts:
    - name: chapter-opener
      template: "Write a compelling opening for chapter {{chapter_number}} of {{novel_title}} in the {{genre}} genre. {{#if previous_summary}}Previous chapter: {{previous_summary}}{{/if}}. Focus on: {{focus_points}}"
      variables: ["chapter_number", "novel_title", "genre", "previous_summary", "focus_points"]
      
    - name: character-interview
      template: "Conduct an interview with character {{character_name}} from {{novel_title}}. Ask about their background, motivations, and role in the story. Personality: {{personality}}"
      variables: ["character_name", "novel_title", "personality"]
      
    - name: plot-twist-generator
      template: "Generate 3 unexpected plot twists for {{novel_title}} at chapter {{current_chapter}}. Current situation: {{current_situation}}. Genre conventions: {{genre}}"
      variables: ["novel_title", "current_chapter", "current_situation", "genre"]
      
  resources:
    - type: documentation
      path: src/webnovel-mcp/README.md
      description: "Core webnovel MCP server documentation"
      
    - type: templates
      path: src/webnovel-mcp/templates/
      description: "Character sheets, plot outlines, and world-building templates"
      
    - type: examples
      path: src/webnovel-mcp/test-project/
      description: "Sample projects and writing examples"
      
  ui_components:
    - name: novel-dashboard
      type: react
      entry: ui/src/components/NovelDashboard.jsx
      description: "Main dashboard for novel project management"
      framework: mcp-ui
      
    - name: character-editor
      type: react
      entry: ui/src/components/CharacterEditor.jsx
      description: "Interactive character creation and editing interface"
      framework: mcp-ui
      
    - name: chapter-writer
      type: react
      entry: ui/src/components/ChapterWriter.jsx
      description: "AI-powered chapter writing interface"
      framework: mcp-ui
      
    - name: timeline-viewer
      type: react
      entry: ui/src/components/TimelineViewer.jsx
      description: "Visual timeline and story structure viewer"
      framework: mcp-ui

# Universal Runtime Support
runtimes:
  - claude_code:
      integration_type: plugin
      install_command: "/plugin install webnovel-agent"
      commands:
        - name: novel-init
          description: "Initialize a new novel project"
        - name: character-create
          description: "Create a new character"
        - name: chapter-write
          description: "Write a chapter with AI assistance"
        - name: timeline-view
          description: "View story timeline"
          
  - claude_cowork:
      integration_type: workspace
      auto_load: true
      workspace_config:
        skills: ["novel-planning", "character-development", "world-building", "chapter-writing"]
        
  - vscode:
      integration_type: extension
      extension_id: "webnovel.webnovel-agent"
      mcp_config:
        command: "python"
        args: ["-m", "webnovel_mcp.server"]
        working_directory: "src/webnovel-mcp"
        
  - cursor:
      integration_type: mcp_server
      mcp_config:
        command: "python"
        args: ["-m", "webnovel_mcp.server"]
        working_directory: "src/webnovel-mcp"
        
  - universal:
      integration_type: mcp
      endpoint: "stdio"
      working_directory: "src/webnovel-mcp"
      fallback_ui: true

# Dependencies
dependencies:
  python: ">=3.10"
  node: ">=18.0"
  packages:
    - name: webnovel-mcp
      version: "^1.0.0"
      source: submodule
      path: "src/webnovel-mcp"
    - name: react
      version: "^18.0"
      source: npm
    - name: "@mcp-ui/client"
      version: "^7.0.0"
      source: npm
    - name: "@mcp-ui/server"
      version: "^6.1.0"
      source: npm

# Installation and Lifecycle
installation:
  hooks:
    pre_install: "scripts/pre-install.sh"
    post_install: "scripts/post-install.sh"
    pre_uninstall: "scripts/cleanup.sh"
    
  setup:
    submodules:
      - name: webnovel-mcp
        repository: https://github.com/netflypsb/webnovel-free-mcp
        path: src/webnovel-mcp
        version: main

# Security and Trust
security:
  permissions:
    - type: filesystem
      scope: "read-write"
      paths: ["./novels/**", "./characters/**", "./world/**", "./templates/**", "src/webnovel-mcp/**"]
      
    - type: network
      scope: "outbound"
      domains: ["api.anthropic.com", "api.openai.com", "github.com"]
      
    - type: system
      scope: "limited"
      commands: ["python", "git"]
      
  trust_score:
    overall: 95
    static_analysis: 98
    runtime_observation: 94
    semantic_verification: 96

# Compatibility Matrix
compatibility:
  frameworks:
    - name: anthropic
      versions: ["claude-code", "claude-cowork"]
      support: full
    - name: mcp
      versions: ["1.0", "1.1"]
      support: full
    - name: crewai
      versions: [">=0.1.0"]
      support: partial
      
  platforms:
    - windows: full
    - macos: full
    - linux: full
    - web: limited

# Categories and Tags for Discovery
categories:
  - writing
  - creativity
  - productivity
  - ai-assistance
  
tags:
  - novel
  - writing
  - fiction
  - storytelling
  - character
  - plot
  - world-building
  - ai
  - claude
  - mcp
EOF

# Create .gitmodules file if it doesn't exist
if [ ! -f ".gitmodules" ]; then
    echo "📝 Creating .gitmodules file..."
    cat > .gitmodules << 'EOF'
[submodule "src/webnovel-mcp"]
	path = src/webnovel-mcp
	url = https://github.com/netflypsb/webnovel-free-mcp
EOF
fi

# Add to .gitignore
echo "📝 Updating .gitignore..."
cat >> .gitignore << 'EOF'

# Submodule working directories
src/webnovel-mcp/.git/
src/webnovel-mcp/.venv/
src/webnovel-mcp/__pycache__/
src/webnovel-mcp/*.pyc

# Build outputs
dist/
build/
*.ap

# Node modules
node_modules/
ui/node_modules/
ui/dist/

# Environment files
.env
.env.local
.env.*.local
EOF

echo "✅ Repository setup completed!"
echo ""
echo "📋 Next Steps:"
echo "   1. Commit the changes: git add . && git commit -m 'Add webnovel-mcp as submodule'"
echo "   2. Push to GitHub: git push origin main"
echo "   3. Create a release to trigger the package build"
echo ""
echo "📁 Structure created:"
echo "   webnovel-agent/"
echo "   ├── src/webnovel-mcp/ (submodule → webnovel-free-mcp)"
echo "   ├── ui/ (React components)"
echo "   ├── scripts/ (Installation scripts)"
echo "   └── .ap/ (Package configuration)"
echo ""
echo "🔗 The webnovel-free-mcp code is now available as a git submodule!"
