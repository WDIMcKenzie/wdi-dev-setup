#!/bin/bash

# Git Helper Script Example
# Customize this for your project's needs

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to show usage
usage() {
  echo "Usage: $0 [command]"
  echo ""
  echo "Commands:"
  echo "  status          - Show current git status"
  echo "  create-feature  - Create a new feature branch"
  echo "  test           - Run tests"
  echo "  backup         - Create a backup branch"
  exit 1
}

# Check current status
status() {
  echo -e "${BLUE}Current Status:${NC}"
  git status
  echo ""
  echo -e "${BLUE}Current Branch:${NC}"
  git branch --show-current
}

# Create feature branch
create_feature() {
  if [ -z "$1" ]; then
    echo "Usage: $0 create-feature <feature-name>"
    exit 1
  fi
  
  FEATURE_NAME="$1"
  BRANCH_NAME="feature/$FEATURE_NAME"
  
  echo -e "${BLUE}Creating feature branch: $BRANCH_NAME${NC}"
  
  # Ensure we're on develop
  git checkout develop
  git pull origin develop
  
  # Create feature branch
  git checkout -b "$BRANCH_NAME"
  
  echo -e "${GREEN}Feature branch created: $BRANCH_NAME${NC}"
}

# Run tests
test() {
  echo -e "${BLUE}Running tests...${NC}"
  pnpm test
}

# Create backup
backup() {
  CURRENT_BRANCH=$(git branch --show-current)
  BACKUP_NAME="backup/$(date +%Y%m%d-%H%M%S)-${CURRENT_BRANCH}"
  
  echo -e "${BLUE}Creating backup branch: $BACKUP_NAME${NC}"
  git branch "$BACKUP_NAME"
  
  echo -e "${GREEN}Backup created: $BACKUP_NAME${NC}"
}

# Main command handler
case "$1" in
  status)
    status
    ;;
  create-feature)
    create_feature "$2"
    ;;
  test)
    test
    ;;
  backup)
    backup
    ;;
  *)
    usage
    ;;
esac

