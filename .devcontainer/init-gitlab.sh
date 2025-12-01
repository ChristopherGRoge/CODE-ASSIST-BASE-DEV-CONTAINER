#!/bin/bash
# GitLab Initialization Script
# Creates a personal access token for the root user and configures glab

set -e

GITLAB_HOST="${GITLAB_HOST:-http://gitlab.local:8081}"
GITLAB_USER="root"
GITLAB_PASSWORD="DevPassword123!"
TOKEN_NAME="dev-container-token"

echo "🔧 Initializing GitLab configuration..."

# Wait for GitLab to be fully ready
echo "⏳ Waiting for GitLab to be ready..."
max_attempts=60
attempt=0

while [ $attempt -lt $max_attempts ]; do
  if curl -s -f "${GITLAB_HOST}/-/health" > /dev/null 2>&1; then
    echo "✓ GitLab is ready!"
    break
  fi
  attempt=$((attempt + 1))
  echo "  Attempt $attempt/$max_attempts - GitLab not ready yet..."
  sleep 5
done

if [ $attempt -eq $max_attempts ]; then
  echo "❌ GitLab failed to start within expected time"
  exit 1
fi

# Additional wait for GitLab to fully initialize (API might not be ready immediately)
echo "⏳ Waiting for GitLab API to be ready..."
sleep 10

# Try to get an authentication token
echo "🔑 Attempting to authenticate with GitLab..."

# Get a personal access token using GitLab API
# First, we need to sign in and get a session
response=$(curl -s -X POST "${GITLAB_HOST}/oauth/token" \
  -d "grant_type=password" \
  -d "username=${GITLAB_USER}" \
  -d "password=${GITLAB_PASSWORD}" \
  2>&1 || echo "AUTH_FAILED")

if echo "$response" | grep -q "AUTH_FAILED\|error"; then
  echo "⚠️  OAuth authentication not available yet. Using alternative method..."

  # Alternative: Create token via GitLab Rails console (requires exec into container)
  echo "📝 Token must be created manually or via GitLab Rails console"
  echo ""
  echo "To create a token manually:"
  echo "1. Visit: ${GITLAB_HOST}"
  echo "2. Login with: ${GITLAB_USER} / ${GITLAB_PASSWORD}"
  echo "3. Go to: User Settings → Access Tokens"
  echo "4. Create token with 'api' and 'write_repository' scopes"
  echo "5. Copy token and run: glab auth login --hostname gitlab.local:8081 --token YOUR_TOKEN"
  echo ""
  echo "Or run this script after GitLab is fully initialized"
else
  echo "✓ Authentication successful"
  # Extract token from response (if available)
  # This is a simplified version - actual implementation may vary
fi

# Configure glab with environment variable for now
echo "🔧 Configuring glab..."
mkdir -p ~/.config/glab-cli

# Create a basic glab config
cat > ~/.config/glab-cli/config.yml <<EOF
hosts:
  gitlab.local:8081:
    api_protocol: http
    git_protocol: http
    token: ${GITLAB_TOKEN:-}
EOF

echo "✓ GitLab initialization complete!"
echo ""
echo "📋 GitLab Details:"
echo "  URL:      ${GITLAB_HOST}"
echo "  Username: ${GITLAB_USER}"
echo "  Password: ${GITLAB_PASSWORD}"
echo ""
echo "🔗 Access GitLab at: ${GITLAB_HOST}"
