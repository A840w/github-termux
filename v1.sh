#!/bin/bash


RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}🔄 Updating Termux packages...${NC}"
pkg update && pkg upgrade -y

echo -e "${CYAN}📂 Checking storage permissions...${NC}"
if [ -d "/storage/emulated/0/Documents" ]; then
    echo -e "${GREEN}✅ Storage access granted.${NC}"
else
    echo -e "${RED}❌ Storage access not available.${NC}"
    echo -e "${YELLOW}👉 Please run: termux-setup-storage${NC}"
    exit 1
fi

echo -e "${CYAN}👤 Enter your GitHub username:${NC}"
read GITHUB_USER
echo -e "${CYAN}📧 Enter your GitHub email:${NC}"
read GITHUB_EMAIL
echo -e "${CYAN}🔑 Enter your GitHub PAT (Personal Access Token):${NC}"
read GITHUB_PAT

# Store as environment variables
export GITHUB_USER
export GITHUB_EMAIL
export GITHUB_PAT

echo -e "${CYAN}⚙️ Configuring Git...${NC}"
git config --global user.name "$GITHUB_USER"
git config --global user.email "$GITHUB_EMAIL"

echo -e "${CYAN}📂 Creating workspace in Documents...${NC}"
WORKSPACE="/storage/emulated/0/Documents/workspace"
mkdir -p "$WORKSPACE"
cd "$WORKSPACE"

echo -e "${CYAN}🔗 Enter the GitHub project URL to clone:${NC}"
read PROJECT_URL

echo -e "${CYAN}📥 Cloning project...${NC}"
git clone "$PROJECT_URL"

# Extract repo name from URL
REPO_NAME=$(basename "$PROJECT_URL" .git)
cd "$REPO_NAME"

echo -e "${CYAN}🔄 Pulling latest changes from master...${NC}"
git pull origin master

echo -e "${GREEN}🎉 Setup complete! Your project is ready in:${NC} $WORKSPACE/$REPO_NAME"
