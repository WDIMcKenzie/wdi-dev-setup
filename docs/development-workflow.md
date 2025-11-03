# Development Workflow Guide

Best practices and workflows for developing WDI projects.

## Overview

This guide covers:
- Git workflow
- Branching strategy
- Commit conventions
- Pull request process
- Code review guidelines

## Git Workflow

### Branch Strategy

WDI projects use **Git Flow**:

```
main (production)
  └── develop (integration)
       └── feature/* (feature branches)
       └── fix/* (bug fixes)
```

### Main Branches

- **`main`**: Production-ready code, always stable
- **`develop`**: Integration branch for features

### Working Branches

- **`feature/*`**: New features
- **`fix/*`**: Bug fixes
- **`hotfix/*`**: Critical production fixes

## Daily Workflow

### Starting Work

1. **Update your local develop**:
   ```bash
   git checkout develop
   git pull origin develop
   ```

2. **Create feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Work on your feature**:
   - Write code
   - Test locally
   - Commit frequently

### Making Commits

Write clear, descriptive commit messages:

```bash
# Good commit message format
git commit -m "feat: Add user authentication"

# Commit types:
# feat: New feature
# fix: Bug fix
# docs: Documentation
# style: Formatting
# refactor: Code restructuring
# test: Tests
# chore: Maintenance
```

### Pushing Changes

```bash
# Push feature branch
git push origin feature/your-feature-name

# First push (set upstream)
git push -u origin feature/your-feature-name
```

## Pull Requests

### Creating a PR

1. **Push your branch**:
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create PR on GitHub**:
   - Go to repository
   - Click "New Pull Request"
   - Select your branch
   - Fill in PR description

### PR Best Practices

**Title Format**:
```
feat: Add user authentication
fix: Resolve login redirect issue
```

**Description Template**:
```markdown
## Description
Brief description of changes

## Type of Change
- [ ] New feature
- [ ] Bug fix
- [ ] Documentation
- [ ] Refactor

## Testing
- [ ] Tested locally
- [ ] Unit tests added/updated
- [ ] Integration tests pass

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-reviewed
- [ ] Documentation updated
- [ ] No breaking changes (or documented)
```

### Code Review Process

1. **Self-review first**:
   - Review your own changes
   - Test thoroughly
   - Check for typos, errors

2. **Request review**:
   - Assign reviewers
   - Add labels
   - Add to project board if applicable

3. **Respond to feedback**:
   - Address comments
   - Make requested changes
   - Push updates to same branch

4. **After approval**:
   - Merge to `develop`
   - Delete feature branch

## Commit Conventions

### Conventional Commits

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

[optional body]

[optional footer]
```

**Examples**:
```
feat(auth): Add OAuth login

fix(api): Resolve timeout issue

docs(readme): Update installation instructions

refactor(utils): Simplify error handling
```

### Commit Types

- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation only
- `style`: Code style (formatting, etc.)
- `refactor`: Code refactoring
- `test`: Adding/updating tests
- `chore`: Maintenance tasks

## Code Standards

### TypeScript/JavaScript

- Use TypeScript for type safety
- Follow ESLint rules
- Format with Prettier
- 2-space indentation
- 80 character line length
- Single quotes for strings

### React/Next.js

- Prefer functional components
- Use hooks properly
- Server components when possible
- Follow project patterns

### Testing

- Write unit tests for utilities
- Integration tests for APIs
- E2E tests for critical flows
- Test before committing

## Pull Request Checklist

Before submitting:

- [ ] Code follows style guidelines
- [ ] All tests pass
- [ ] No console errors
- [ ] Documentation updated
- [ ] Commit messages follow conventions
- [ ] Branch is up to date with develop
- [ ] Self-reviewed code
- [ ] PR description is complete

## Merging

### Merge to Develop

Once PR is approved:

1. **Squash and merge** (preferred) or **Merge commit**
2. **Delete branch** (optionally automated)
3. **Update local**:
   ```bash
   git checkout develop
   git pull origin develop
   ```

### Merge to Main

Only stable, tested code goes to `main`:

1. All tests pass
2. Code reviewed
3. Documentation updated
4. No known issues

## Troubleshooting

### Merge Conflicts

**Prevention**:
```bash
# Keep branch updated
git checkout develop
git pull origin develop
git checkout feature/your-feature
git merge develop
# Resolve conflicts if any
```

**Resolution**:
1. Identify conflicting files
2. Edit to resolve conflicts
3. Test after resolution
4. Commit resolution

### Undoing Changes

```bash
# Undo last commit (keep changes)
git reset --soft HEAD~1

# Undo last commit (discard changes)
git reset --hard HEAD~1

# Undo uncommitted changes
git checkout -- <file>
```

### Branch Cleanup

```bash
# Delete local branch
git branch -d feature/old-feature

# Delete remote branch
git push origin --delete feature/old-feature
```

## Additional Resources

- [Git Flow](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow)
- [Conventional Commits](https://www.conventionalcommits.org/)
- [GitHub Flow](https://guides.github.com/introduction/flow/)

