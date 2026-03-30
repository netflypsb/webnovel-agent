# Webnovel Agent Repository Setup Guide

## 🎯 Solution: Git Submodule Approach

You're absolutely correct! The webnovel-agent package needs access to the webnovel-free-mcp code, but we **should not copy/paste** it. Here's the proper approach using the Agent Package standard:

## **📦 Repository Structure**

```
webnovel-agent/                    # https://github.com/netflypsb/webnovel-agent
├── src/webnovel-mcp/            # 🔄 Git submodule → webnovel-free-mcp
├── ui/                           # React UI components
├── scripts/                      # Installation & setup scripts
├── .ap/                         # Package configuration
└── README.md                    # Package documentation
```

## **🔧 Setup Options**

### **Option 1: Git Submodule (Recommended)**

**Benefits:**
- No code duplication
- Automatic updates from upstream
- Clear dependency tracking
- Version control integration

**Setup:**
```bash
# In the webnovel-agent repository
git submodule add https://github.com/netflypsb/webnovel-free-mcp src/webnovel-mcp
git submodule init
git submodule update --init --recursive
```

### **Option 2: Build-Time Download**

**Benefits:**
- No git submodules
- Automatic during package build
- Can pin to specific versions

**Setup:**
```yaml
# .ap/build.yml
sources:
  mcp_server:
    type: git_download
    repository: https://github.com/netflypsb/webnovel-free-mcp
    version: main
    destination: src/webnovel-mcp
```

### **Option 3: Package Dependency**

**Benefits:**
- Treat as external dependency
- Can install from PyPI
- Clean separation

**Setup:**
```yaml
# .ap/manifest.yaml
dependencies:
  packages:
    - name: webnovel-mcp
      version: "^1.0.0"
      source: pypi
```

## **🚀 Recommended Implementation**

### **Step 1: Create the Repository**

```bash
# Create new repository
mkdir webnovel-agent
cd webnovel-agent
git init

# Add webnovel-free-mcp as submodule
git submodule add https://github.com/netflypsb/webnovel-free-mcp src/webnovel-mcp
```

### **Step 2: Update Package Manifest**

```yaml
# .ap/manifest.yaml
sources:
  mcp_server:
    type: git_submodule
    repository: https://github.com/netflypsb/webnovel-free-mcp
    path: src/webnovel-mcp
    version: main

capabilities:
  mcp_servers:
    - name: webnovel-mcp
      command: ["python", "-m", "webnovel_mcp.server"]
      working_directory: "src/webnovel-mcp"
      source_ref: mcp_server
```

### **Step 3: Installation Integration**

```bash
# scripts/post-install.sh
echo "📦 Setting up webnovel-mcp submodule..."
cd src/webnovel-mcp
git checkout main
pip install -e .
cd ../..
```

### **Step 4: Build Process**

```yaml
# .github/workflows/release.yml
jobs:
  build:
    steps:
      - name: Checkout submodules
        uses: actions/checkout@v4
        with:
          submodules: recursive
          
      - name: Install dependencies
        run: |
          cd src/webnovel-mcp
          pip install -e .
```

## **🔄 How It Works**

### **For Users:**
```bash
# Install package (automatically handles submodule)
ap install webnovel-agent

# The installer will:
# 1. Clone the repository
# 2. Initialize and update submodules
# 3. Install dependencies
# 4. Configure everything
```

### **For Developers:**
```bash
# Update to latest webnovel-free-mcp
cd src/webnovel-mcp
git pull origin main
cd ..
git add src/webnovel-mcp
git commit -m "Update webnovel-mcp submodule"

# Pin to specific version
cd src/webnovel-mcp
git checkout v1.2.0
cd ..
git add src/webnovel-mcp
git commit -m "Pin webnovel-mcp to v1.2.0"
```

## **📋 Quick Setup Script**

I've created `scripts/setup-repo.sh` that handles everything:

```bash
# Run the setup script
chmod +x scripts/setup-repo.sh
./scripts/setup-repo.sh
```

This script will:
1. ✅ Add webnovel-free-mcp as git submodule
2. ✅ Update the package manifest
3. ✅ Configure installation scripts
4. ✅ Set up .gitignore properly
5. ✅ Create proper repository structure

## **🎯 Benefits of This Approach**

1. **No Code Duplication**: Single source of truth for webnovel-mcp
2. **Version Control**: Track exactly which version of webnovel-mcp is used
3. **Easy Updates**: Pull updates from upstream when needed
4. **Clean Separation**: Package code vs. core MCP server code
5. **Proper Dependencies**: Clear relationship between packages

## **🔄 Alternative: Package Registry**

If you prefer not to use git submodules, you could also:

1. **Publish webnovel-mcp to PyPI** as a separate package
2. **Reference it as a dependency** in the Agent Package
3. **Install it during package setup**

```yaml
dependencies:
  packages:
    - name: webnovel-mcp
      version: "^1.0.0"
      source: pypi
```

## **📝 Recommendation**

**Use the git submodule approach** because:
- It maintains the direct relationship between the projects
- No need to publish webnovel-mcp separately
- Easy to track and update versions
- Clear dependency management
- Works well with the Agent Package standard

The setup script I created will handle all the configuration automatically. Just run it after creating the new repository!
