# Requesting Project Access

Guide for requesting and gaining access to WDI projects.

## Overview

All WDI projects are private and require explicit invitation. This guide explains how to request access.

## How to Request Access

### Step 1: Identify the Project Administrator

Contact the project lead or administrator. They can be identified by:
- Project documentation
- Team communications
- Your supervisor or team lead

### Step 2: Send Access Request

Include in your request:
- Your full name
- Your GitHub username
- Your email address
- Which project(s) you need access to
- Brief reason for access (role, task, etc.)

**Example Email**:
```
Subject: Access Request - [Project Name]

Hi [Administrator Name],

I would like to request access to [Project Name] for [reason].

Details:
- GitHub Username: your-username
- Email: your.email@example.com
- Project(s): [List project names]

Thank you!
```

### Step 3: Wait for Invitation

You'll receive a GitHub invitation via:
- Email notification
- GitHub notification (bell icon)

### Step 4: Accept Invitation

**Via Email**:
1. Click the link in the invitation email
2. Sign in to GitHub if needed
3. Click "Accept invitation"

**Via GitHub**:
1. Go to https://github.com/notifications
2. Find the invitation
3. Click "Accept"

## After Gaining Access

### Clone the Repository

Once you have access:

```bash
# Clone using SSH (recommended)
git clone git@github.com:WDIMcKenzie/[project-name].git

# Or clone using HTTPS
git clone https://github.com/WDIMcKenzie/[project-name].git
```

### Set Up the Project

```bash
cd [project-name]

# Install dependencies
pnpm install

# Read the project README
cat README.md

# Follow project-specific setup instructions
```

### Verify Access

You should be able to:
- Clone the repository
- Push to feature branches
- Create pull requests
- View project discussions

## Access Levels

WDI projects may have different access levels:

### Read Access
- View code
- Clone repository
- Create issues/PRs
- Cannot push directly

### Write Access
- All read permissions
- Push to feature branches
- Create and merge PRs

### Admin Access
- All write permissions
- Manage repository settings
- Manage collaborators
- Only for project administrators

## Troubleshooting

### Invitation Not Received

**Check**:
1. Spam/junk folder
2. GitHub notifications: https://github.com/notifications
3. Email associated with GitHub account

**Solution**: Contact the administrator again

### Can't Clone Repository

**Problem**: "Permission denied" or "Repository not found"

**Possible causes**:
1. Invitation not accepted
2. Using wrong account
3. SSH key not configured

**Solutions**:
```bash
# Verify you're logged into the correct GitHub account
gh auth status

# Verify SSH key is set up
ssh -T git@github.com

# Try cloning with HTTPS if SSH fails
git clone https://github.com/WDIMcKenzie/[project-name].git
```

### Access Revoked

If you lose access:
1. Contact the project administrator
2. Explain why you need access
3. Wait for re-invitation

## Best Practices

1. **Request access early** - Don't wait until you need it urgently
2. **Be specific** - Mention which project(s) you need
3. **Follow up** - If you don't hear back, send a polite follow-up
4. **Respect privacy** - Don't share access or code outside the team

## Getting Help

If you have issues with access:

1. Contact the project administrator
2. Check project documentation
3. Review [GitHub documentation](https://docs.github.com/en/account-and-profile/managing-access-to-your-personal-repositories)
4. Contact your team lead or supervisor

## Additional Resources

- [GitHub Invitations Documentation](https://docs.github.com/en/account-and-profile/setting-up-and-managing-your-github-user-account/managing-access-to-your-personal-repositories)
- [GitHub Access Control](https://docs.github.com/en/get-started/learning-about-github/access-permissions-on-github)

