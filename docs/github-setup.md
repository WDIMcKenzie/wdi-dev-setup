# GitHub Setup Guide

Complete guide for setting up GitHub for WDI development.

## Overview

This guide covers:
- GitHub account setup
- SSH key configuration
- Git configuration
- GitHub CLI setup

## GitHub Account Setup

### Create Account

1. Go to [github.com](https://github.com/)
2. Click "Sign up"
3. Follow the registration process
4. Verify your email address

### Profile Setup

1. Upload a profile picture (optional but recommended)
2. Add your name and bio
3. Set your location if desired

## SSH Key Setup

### Why SSH Keys?

SSH keys provide secure, password-less authentication to GitHub. They're required for:
- Cloning repositories
- Pushing code
- Pulling updates

### Generate SSH Key

```bash
# Generate a new Ed25519 key (recommended)
ssh-keygen -t ed25519 -C "your_email@example.com"

# Or if Ed25519 isn't supported, use RSA
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"
```

**Prompts**:
1. File location: Press Enter for default (`~/.ssh/id_ed25519`)
2. Passphrase: Optional but recommended for security

### Add SSH Key to SSH Agent

**macOS/Linux**:
```bash
# Start the SSH agent
eval "$(ssh-agent -s)"

# Add your key
ssh-add ~/.ssh/id_ed25519

# If you used a passphrase, enter it when prompted
```

**Windows (Git Bash)**:
```bash
eval $(ssh-agent -s)
ssh-add ~/.ssh/id_ed25519
```

### Add SSH Key to GitHub

1. **Copy your public key**:
   ```bash
   cat ~/.ssh/id_ed25519.pub
   # Copy the entire output
   ```

2. **Add to GitHub**:
   - Go to https://github.com/settings/keys
   - Click "New SSH key"
   - Title: Descriptive name (e.g., "MacBook Pro 2024")
   - Key: Paste your public key
   - Click "Add SSH key"

3. **Verify**:
   ```bash
   ssh -T git@github.com
   # Should see: "Hi [username]! You've successfully authenticated..."
   ```

### Multiple Machines

You can add multiple SSH keys (one per machine):

1. Generate a unique key for each machine
2. Give each key a descriptive title on GitHub
3. Add all keys to your GitHub account

## Git Configuration

### Basic Configuration

```bash
# Set your name
git config --global user.name "Your Name"

# Set your email
git config --global user.email "your_email@example.com"

# Verify
git config --global --list
```

### Recommended Settings

```bash
# Set default branch name to 'main'
git config --global init.defaultBranch main

# Set pull strategy
git config --global pull.rebase false

# Enable colored output
git config --global color.ui auto

# Set default editor (optional)
git config --global core.editor "code --wait"  # VS Code
# Or: git config --global core.editor vim
```

### Credential Helper (Optional)

**macOS**:
```bash
git config --global credential.helper osxkeychain
```

**Windows**:
```bash
git config --global credential.helper wincred
```

**Linux**:
```bash
git config --global credential.helper cache
```

## GitHub CLI Setup

GitHub CLI (`gh`) provides command-line access to GitHub features.

### Install GitHub CLI

**macOS**:
```bash
brew install gh
```

**Linux**:
```bash
# Debian/Ubuntu
sudo apt install gh

# Or download from: https://cli.github.com/
```

**Windows**:
Download installer from [cli.github.com](https://cli.github.com/)

### Authenticate

```bash
gh auth login

# Follow prompts:
# 1. Choose GitHub.com
# 2. Choose HTTPS or SSH
# 3. Authenticate via browser
# 4. Choose default git protocol
```

### Verify

```bash
gh auth status
gh api user
```

### Useful Commands

```bash
# View issues
gh issue list

# Create pull request
gh pr create

# Clone repository
gh repo clone WDIMcKenzie/project-name

# Check repository status
gh repo view
```

## Testing Your Setup

### Clone a Test Repository

```bash
# Clone using SSH
git clone git@github.com:WDIMcKenzie/wdi-dev-setup.git

# Should clone without password prompt
```

### Verify Git Configuration

```bash
git config --global --list
# Verify user.name and user.email are correct
```

## Troubleshooting

### SSH Authentication Fails

**Problem**: "Permission denied (publickey)"

**Solutions**:

1. **Verify key is added**:
   ```bash
   ssh -T git@github.com
   ```

2. **Check SSH agent**:
   ```bash
   ssh-add -l
   # If empty, add key:
   ssh-add ~/.ssh/id_ed25519
   ```

3. **Verify key on GitHub**:
   - Go to https://github.com/settings/keys
   - Ensure your key is listed

4. **Test connection**:
   ```bash
   ssh -vT git@github.com
   # Look for authentication errors
   ```

### Multiple SSH Keys

If you have multiple keys, create `~/.ssh/config`:

```
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519
  IdentitiesOnly yes
```

### Git Credentials

**Problem**: Git keeps asking for credentials

**Solution**: Use SSH instead of HTTPS:
```bash
# Change remote URL to SSH
git remote set-url origin git@github.com:WDIMcKenzie/repo.git
```

## Security Best Practices

1. **Use SSH keys** instead of HTTPS passwords
2. **Set a passphrase** on your SSH key
3. **Use different keys** for different machines
4. **Keep keys private** - never share private keys
5. **Rotate keys** periodically (at least once a year)

## Additional Resources

- [GitHub SSH Documentation](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)
- [Git Documentation](https://git-scm.com/doc)
- [GitHub CLI Documentation](https://cli.github.com/manual/)

