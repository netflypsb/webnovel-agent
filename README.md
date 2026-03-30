# Webnovel Agent Package

A complete webnovel writing and management system with AI-powered assistance, rich UI components, and cross-platform compatibility.

## 🚀 Quick Start

### Installation

```bash
# Install from GitHub
ap install github://netflypsb/webnovel-free-mcp/webnovel-agent

# Or from universal registry
ap install webnovel-agent
```

### Platform Setup

**Claude Code:**
```bash
/plugin marketplace add https://github.com/netflypsb/webnovel-free-mcp
/plugin install webnovel-agent@netflypsb
```

**VS Code:**
1. Open Extensions panel
2. Search for "Webnovel Agent"
3. Click Install

**Cursor/Windsurf:**
```bash
# MCP server auto-configuration
ap install webnovel-agent --platform cursor
```

## 📦 Package Contents

### Core Components

- **MCP Server**: `webnovel-mcp` - Core project management functionality
- **Skills**: Planning, character development, world-building, chapter writing
- **Agents**: Writing assistant, editor agent
- **UI Components**: Dashboard, character editor, chapter writer, timeline viewer
- **Prompts**: Chapter writing, character interviews, plot generation
- **Templates**: Character sheets, chapter outlines, world-building templates

### Features

- 📚 **Complete Project Management**: Track novels, characters, chapters, and world-building
- 🤖 **AI-Powered Assistance**: Intelligent character development and plot suggestions
- 🎨 **Rich UI Interface**: Modern React components for intuitive project management
- 🔄 **Cross-Platform**: Works with Claude Code, VS Code, Cursor, Windsurf, and more
- 📝 **Smart Prompts**: Context-aware prompts for various writing tasks
- 🗺️ **Timeline Visualization**: Interactive story structure and timeline views
- 🌍 **World Building**: Comprehensive tools for creating fictional worlds
- 📊 **Progress Tracking**: Word counts, chapter progress, project analytics

## 🛠️ Usage

### Creating Your First Novel

```bash
# Initialize a new project
novel-init "My Novel Title" --genre fantasy --target-words 80000

# Create your protagonist
character-create --name "Elena Starweaver" --role protagonist

# Start writing
chapter-write --chapter 1 --focus "opening scene"
```

### AI-Assisted Writing

```bash
# Get AI help with character development
character-interview "Elena Starweaver"

# Generate plot twists
plot-twist-generator --chapter 15 --current-situation "Elena discovers her magic"

# Write with AI assistance
chapter-write --chapter 5 --ai-assist --style "descriptive"
```

### Project Management

```bash
# View project dashboard
project-dashboard

# Check timeline and structure
timeline-view

# Run continuity check
continuity-check

# Export project summary
export-project --format markdown --output "my-novel-summary.md"
```

## 🎨 UI Components

### Novel Dashboard
- Project overview with statistics
- Quick action buttons
- Recent projects and activity feed

### Character Editor
- Comprehensive character creation forms
- AI-powered character interviews
- Relationship mapping tools

### Chapter Writer
- AI-assisted writing interface
- Context-aware suggestions
- Progress tracking and word count goals

### Timeline Viewer
- Visual story structure representation
- Chapter sequencing tools
- Plot point mapping

## 🔧 Configuration

### Basic Configuration

```yaml
# ~/.webnovel-agent/config.yaml
general:
  default_projects_path: "./novels"
  auto_save: true
  backup_enabled: true
  
ai:
  default_model: "claude-3.5-sonnet"
  temperature: 0.7
  max_tokens: 4000
  
writing:
  default_word_count_target: 2500
  auto_format: true
  grammar_check: true
```

### Platform-Specific Setup

**Claude Code:**
```bash
# Available commands
/novel-init
/character-create
/chapter-write
/timeline-view
/project-dashboard
```

**VS Code:**
- Command palette: `Webnovel Agent: New Project`
- Explorer context menu: Create character/chapter
- Status bar: Project statistics and quick actions

**Cursor/Windsurf:**
- MCP server integration
- Tool palette access
- Real-time collaboration features

## 📚 Templates and Examples

### Character Template
```markdown
# Character Sheet

## Basic Information
- **Name**: Elena Starweaver
- **Age**: 25
- **Gender**: Female
- **Occupation**: Mage Apprentice

## Physical Description
- **Appearance**: Slender build, silver hair, piercing blue eyes
- **Clothing Style**: Practical robes with enchanted runes
- **Notable Features**: Glowing tattoo on left forearm

## Personality
- **Key Traits**: Curious, determined, occasionally reckless
- **Strengths**: Quick learner, loyal friend
- **Weaknesses**: Impulsive, trusts too easily
- **Fears**: Failing her mentor, losing control of her magic
- **Desires**: To become a full mage, uncover her family's secrets
```

### Chapter Outline Template
```markdown
# Chapter Outline

## Chapter Information
- **Chapter Number**: 1
- **Title**: The Unexpected Discovery
- **Word Count Target**: 2500
- **POV Character**: Elena Starweaver

## Summary
Elena discovers an ancient artifact in the library that reveals hidden magical abilities.

## Key Events
1. Elena studies late in the forbidden section
2. Accidentally activates the artifact
3. Experiences visions of her past
4. Realizes her family's magical heritage

## Character Development
Elena moves from curious student to someone with a destiny she must fulfill.

## Plot Advancement
Introduces the central mystery and sets Elena on her journey.
```

## 🔍 Security and Trust

- **Trust Score**: 95/100
- **Signed Package**: Cryptographically verified
- **Security Analysis**: Comprehensive vulnerability scanning
- **Permission Boundaries**: Controlled file system and network access
- **Audit Logging**: Complete action tracking

## 🤝 Support

- **Documentation**: https://docs.webnovel-agent.com
- **Community Discord**: https://discord.gg/webnovel-agent
- **Issue Tracker**: https://github.com/netflypsb/webnovel-free-mcp/issues
- **Discussions**: https://github.com/netflypsb/webnovel-free-mcp/discussions

## 📄 License

MIT License - see [LICENSE](../../LICENSE) file for details.

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](../../CONTRIBUTING.md) for guidelines.

### Development Setup

```bash
# Clone the repository
git clone https://github.com/netflypsb/webnovel-free-mcp.git
cd webnovel-free-mcp/webnovel-agent

# Install dependencies
pip install -e ../src/webnovel_mcp/
cd ui && npm install

# Build UI components
npm run build

# Test the package
ap test --platform all
```

## 🔄 Version History

### v1.0.0 (Current)
- Initial release
- Complete webnovel management system
- AI-powered assistance
- Cross-platform compatibility
- Rich UI components

---

**Transform your creative writing process with Webnovel Agent!** 🚀📚✨
