#!/bin/bash

# Initialize Git repository
git init .
git add .
git commit -m "Initial commit with 50 SEO pages"

# Create GitHub repository
REPO_NAME="ai-api-seo-pages"

# Get GitHub PAT from secrets
source /home/dcyinvest/.openclaw/workspace-apollo/secrets/github_token.sh

# Create repo using GitHub API
curl -H "Authorization: token $GITHUB_TOKEN" \
     -H "Accept: application/vnd.github.v3+json" \
     -d "{\"name\":\"$REPO_NAME\",\"auto_init\":false}" \
     https://api.github.com/user/repos

# Add remote and push
git remote add origin "https://github.com/apolloagmanager/$REPO_NAME.git"
git push -u origin master

echo "Repository created and pushed to GitHub"

echo "Now create Cloudflare Pages site:"
echo "1. Go to https://dash.cloudflare.com"
echo "2. Create new Pages project"
echo "3. Connect GitHub repository $REPO_NAME"
echo "4. Set build command to empty (static site)"
echo "5. Set output directory to 'pages'"
echo "6. Deploy"
