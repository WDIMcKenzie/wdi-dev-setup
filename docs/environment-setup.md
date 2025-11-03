# Environment Setup Guide

Detailed guide for setting up your local development environment.

## Table of Contents

1. [System Requirements](#system-requirements)
2. [Node.js and pnpm Setup](#nodejs-and-pnpm-setup)
3. [Docker Setup](#docker-setup)
4. [IDE Configuration](#ide-configuration)
5. [Verification](#verification)

## System Requirements

### Minimum Requirements

- **Operating System**: macOS 10.15+, Windows 10+, or Linux (Ubuntu 20.04+)
- **RAM**: 8GB minimum, 16GB recommended
- **Storage**: 10GB free space
- **CPU**: Multi-core processor (2+ cores recommended)

## Node.js and pnpm Setup

### Using Volta (Recommended)

Volta automatically manages Node.js and pnpm versions per project.

#### Install Volta

**macOS/Linux**:
```bash
curl https://get.volta.sh | bash
# Restart terminal after installation
```

**Windows**:
Download installer from [volta.sh](https://docs.volta.sh/guide/getting-started)

#### Install Node.js and pnpm

```bash
volta install node@20.11.1
volta install pnpm@8.15.4
```

Volta will automatically use the correct versions when you enter a project directory.

### Manual Installation

#### Install Node.js

1. Download Node.js 20.11.1 from [nodejs.org](https://nodejs.org/)
2. Run the installer
3. Verify installation:
   ```bash
   node --version  # Should show v20.11.1
   npm --version   # Comes with Node.js
   ```

#### Install pnpm

```bash
npm install -g pnpm@8.15.4
pnpm --version  # Should show 8.15.4
```

### Configure pnpm

Set up pnpm store location (optional):

```bash
# macOS/Linux
pnpm config set store-dir ~/.pnpm-store

# Windows
pnpm config set store-dir C:\pnpm-store
```

## Docker Setup

### Install Docker Desktop

1. **Download**: [Docker Desktop](https://www.docker.com/products/docker-desktop/)
2. **Install**: Run the installer
3. **Start**: Launch Docker Desktop

### Verify Docker Installation

```bash
docker --version
docker-compose --version
docker ps  # Should show running containers (may be empty initially)
```

### Docker Configuration

**Resource Allocation** (recommended):
- Memory: 4GB minimum
- CPU: 2 cores minimum
- Disk: 20GB minimum

To adjust:
1. Open Docker Desktop
2. Go to Settings > Resources
3. Adjust allocations

### Test Docker

Run a test container:

```bash
docker run hello-world
```

You should see a success message.

## IDE Configuration

### VS Code (Recommended)

#### Install Extensions

Essential extensions:
- **ESLint** - Linting
- **Prettier** - Code formatting
- **TypeScript** - TypeScript support
- **Docker** - Docker support

Install via VS Code:
1. Open VS Code
2. Go to Extensions (Cmd/Ctrl + Shift + X)
3. Search and install extensions

#### Recommended Settings

Create/update `.vscode/settings.json`:

```json
{
  "editor.formatOnSave": true,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "editor.codeActionsOnSave": {
    "source.fixAll.eslint": true
  },
  "typescript.tsdk": "node_modules/typescript/lib",
  "typescript.enablePromptUseWorkspaceTsdk": true
}
```

### Other IDEs

- **WebStorm**: Full-featured IDE with excellent TypeScript support
- **Vim/Neovim**: Configurable text editor (advanced users)

## Verification

### Complete Setup Checklist

Run this script to verify your setup:

```bash
#!/bin/bash

echo "Checking development environment..."
echo ""

echo "Node.js:"
node --version || echo "❌ Node.js not found"
echo ""

echo "pnpm:"
pnpm --version || echo "❌ pnpm not found"
echo ""

echo "Docker:"
docker --version || echo "❌ Docker not found"
echo ""

echo "Docker Compose:"
docker-compose --version || echo "❌ Docker Compose not found"
echo ""

echo "Git:"
git --version || echo "❌ Git not found"
echo ""

echo "GitHub CLI (optional):"
gh --version 2>/dev/null || echo "⚠️  GitHub CLI not installed (optional)"
echo ""

echo "✅ Setup verification complete!"
```

### Next Steps

Once your environment is set up:

1. [GitHub Setup](../README.md#github-setup)
2. [Request Project Access](../README.md#requesting-project-access)
3. [Development Workflow](../docs/development-workflow.md)

## Troubleshooting

### Node.js Issues

**Problem**: Wrong Node.js version

**Solution**: Use Volta or nvm to manage versions:
```bash
# With Volta
volta install node@20.11.1

# With nvm
nvm install 20.11.1
nvm use 20.11.1
```

### pnpm Issues

**Problem**: pnpm command not found

**Solution**:
```bash
# Verify installation
which pnpm

# Reinstall if needed
npm install -g pnpm@8.15.4

# Verify PATH
echo $PATH | grep npm
```

### Docker Issues

**Problem**: Docker daemon not running

**Solution**:
- Start Docker Desktop
- On Linux, start Docker service:
  ```bash
  sudo systemctl start docker
  ```

**Problem**: Permission denied

**Solution** (Linux):
```bash
sudo usermod -aG docker $USER
# Log out and back in
```

## Additional Resources

- [Node.js Documentation](https://nodejs.org/docs/)
- [pnpm Documentation](https://pnpm.io/)
- [Docker Documentation](https://docs.docker.com/)
- [Volta Documentation](https://docs.volta.sh/)

