# SSH Keys Guide

Comprehensive guide to SSH key management for GitHub.

## What are SSH Keys?

SSH keys are a pair of cryptographic keys that provide secure authentication:
- **Private key**: Stays on your machine (never share!)
- **Public key**: Added to GitHub (safe to share)

## Generating SSH Keys

### Recommended: Ed25519

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

**Why Ed25519?**
- More secure
- Smaller key size
- Faster performance
- Recommended by GitHub

### Alternative: RSA

If Ed25519 isn't supported:

```bash
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"
```

## Key Generation Process

1. **Run the command**:
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

2. **File location** (press Enter for default):
   ```
   Enter file in which to save the key (/Users/you/.ssh/id_ed25519):
   ```

3. **Passphrase** (recommended):
   ```
   Enter passphrase (empty for no passphrase):
   ```
   - Use a strong passphrase
   - You'll enter this when using the key

4. **Confirm passphrase**:
   ```
   Enter same passphrase again:
   ```

## Adding Key to SSH Agent

The SSH agent manages your keys securely.

### Start SSH Agent

**macOS/Linux**:
```bash
eval "$(ssh-agent -s)"
# Output: Agent pid [number]
```

### Add Your Key

```bash
ssh-add ~/.ssh/id_ed25519
# Enter passphrase if you set one
```

### Verify Key Added

```bash
ssh-add -l
# Should list your key
```

### Auto-Start SSH Agent (macOS)

Create/edit `~/.ssh/config`:

```
Host *
  AddKeysToAgent yes
  UseKeychain yes
  IdentityFile ~/.ssh/id_ed25519
```

Then add to keychain:
```bash
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
```

## Adding Public Key to GitHub

1. **Copy your public key**:
   ```bash
   cat ~/.ssh/id_ed25519.pub
   # Select and copy the entire output
   ```

2. **Add to GitHub**:
   - Go to https://github.com/settings/keys
   - Click "New SSH key"
   - **Title**: Descriptive name (e.g., "MacBook Pro")
   - **Key**: Paste your public key
   - Click "Add SSH key"

3. **Verify**:
   ```bash
   ssh -T git@github.com
   # Should see: "Hi [username]! You've successfully authenticated..."
   ```

## Multiple Keys (Multiple Machines)

If you use multiple machines, generate a unique key for each:

```bash
# On Machine 1
ssh-keygen -t ed25519 -C "machine1@example.com" -f ~/.ssh/id_ed25519_machine1

# On Machine 2
ssh-keygen -t ed25519 -C "machine2@example.com" -f ~/.ssh/id_ed25519_machine2
```

Add both public keys to GitHub with descriptive titles.

Configure SSH to use the right key:

Create `~/.ssh/config`:

```
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_machine1
  IdentitiesOnly yes

# If you have multiple keys for GitHub
Host github-work
  HostName github.com
  User git
  IdentityFile ~/.ssh/id_ed25519_machine2
  IdentitiesOnly yes
```

## Testing SSH Connection

```bash
# Test GitHub connection
ssh -T git@github.com

# Expected output:
# Hi username! You've successfully authenticated, but GitHub does not provide shell access.
```

If you see this, your SSH key is working!

## Troubleshooting

### Key Not Found

**Problem**: `Could not open a connection to your authentication agent`

**Solution**:
```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

### Permission Denied

**Problem**: "Permission denied (publickey)"

**Checklist**:
1. ✅ Key is added to SSH agent: `ssh-add -l`
2. ✅ Public key is on GitHub: https://github.com/settings/keys
3. ✅ Using SSH URL: `git@github.com:...` not `https://...`
4. ✅ Correct key file: Check `~/.ssh/id_ed25519.pub`

### Wrong Key Used

**Problem**: GitHub rejects authentication

**Solution**: Check which key is being used:
```bash
ssh -vT git@github.com
# Look for: "Offering public key: /Users/you/.ssh/id_ed25519"
```

### Key Passphrase Issues

**Problem**: Keeps asking for passphrase

**Solution** (macOS):
```bash
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
```

### Multiple Keys

**Problem**: Wrong key is being used

**Solution**: Use SSH config to specify key:
```
Host github.com
  IdentityFile ~/.ssh/id_ed25519_correct_key
  IdentitiesOnly yes
```

## Security Best Practices

1. **Never share your private key**
2. **Use a strong passphrase**
3. **Rotate keys periodically** (at least annually)
4. **Use different keys for different purposes** (work vs personal)
5. **Remove old keys** when no longer needed

## Rotating SSH Keys

If your key is compromised or you want to rotate:

1. **Generate new key**:
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

2. **Add to GitHub** (new key)

3. **Test new key**:
   ```bash
   ssh -T git@github.com
   ```

4. **Remove old key** from GitHub (optional)

5. **Delete old key** (after verifying new one works):
   ```bash
   rm ~/.ssh/id_ed25519_old
   rm ~/.ssh/id_ed25519_old.pub
   ```

## Additional Resources

- [GitHub SSH Documentation](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)
- [SSH Key Types](https://www.ssh.com/academy/ssh/key)
- [OpenSSH Documentation](https://www.openssh.com/)

