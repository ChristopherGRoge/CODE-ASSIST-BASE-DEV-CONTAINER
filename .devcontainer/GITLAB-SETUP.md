# GitLab Local Development Setup

This dev container includes a fully automated local GitLab CE instance for AI agent development.

## What's Included

- **GitLab CE** - Running at http://localhost:8081
- **Static Credentials** - No manual configuration needed
- **Pre-configured Tools** - git, glab CLI, gitlab-runner, Go, Node.js
- **Auto-authentication** - glab is pre-configured

## Quick Start

### 1. Open Dev Container

**Option A: VS Code (Recommended)**
```bash
# From repository root
code .
# Then: Ctrl+Shift+P → "Dev Containers: Reopen in Container"
```

**Option B: Command Line**
```bash
cd .devcontainer
docker-compose up -d
docker exec -it devcontainer bash
```

### 2. Wait for GitLab to Start

GitLab takes ~2-3 minutes to fully initialize on first start.

Watch the startup:
```bash
docker logs -f gitlab-local
# Wait for: "GitLab is ready!"
```

### 3. Access GitLab

**URL:** http://localhost:8081

**Credentials:**
- Username: `root`
- Password: `DevPassword123!`

### 4. Verify glab Authentication

The init script attempts to configure glab automatically. Verify:

```bash
glab auth status
```

If not authenticated, run:
```bash
glab auth login --hostname gitlab.local:8081
# Choose: Token
# Enter token created in GitLab UI
```

## Creating a Personal Access Token (if needed)

1. Login to GitLab: http://localhost:8081
2. Go to: **User Settings** → **Access Tokens**
3. Create token with scopes:
   - `api`
   - `write_repository`
   - `read_repository`
4. Copy the token
5. Authenticate glab:
   ```bash
   glab auth login --hostname gitlab.local:8081 --token YOUR_TOKEN
   ```

## GitLab Configuration

### Static Configuration

These values are pre-configured and consistent across environments:

| Setting | Value |
|---------|-------|
| GitLab URL | http://localhost:8081 |
| Root Username | `root` |
| Root Password | `DevPassword123!` |
| SSH Port | 2222 |

### Volumes

GitLab data is persisted in Docker volumes:
- `gitlab-config` - Configuration files
- `gitlab-logs` - Log files
- `gitlab-data` - Git repositories and database

### Reset GitLab

To start fresh:
```bash
docker-compose down -v  # Removes volumes
docker-compose up -d
```

## Using GitLab

### Create a Project

**Via UI:**
1. Visit http://localhost:8081
2. Click **New Project** → **Create blank project**
3. Enter project name and click **Create project**

**Via glab:**
```bash
glab repo create my-project --private --description "My AI agent project"
```

### Clone a Project

```bash
# Via HTTP
glab repo clone root/my-project

# Or with git directly
git clone http://localhost:8081/root/my-project.git
```

### Push to GitLab

```bash
cd my-project
git add .
git commit -m "Initial commit"
git push origin main
```

### Create Merge Request

```bash
git checkout -b feature/new-feature
# Make changes
git add .
git commit -m "Add new feature"
git push origin feature/new-feature

glab mr create --title "Add new feature" \
  --description "Implements xyz functionality"
```

## Webhook Configuration (Future)

When you're ready to integrate AI agents:

1. Go to **Project Settings** → **Webhooks**
2. Add webhook URL: `http://devcontainer:3000/webhook`
3. Select triggers:
   - ✓ Push events
   - ✓ Merge request events
   - ✓ Issue events
4. Your AI agent will receive events and respond

## Troubleshooting

### GitLab Won't Start

```bash
# Check GitLab logs
docker logs gitlab-local

# Check health
docker exec gitlab-local gitlab-rake gitlab:check

# Restart GitLab
docker restart gitlab-local
```

### Port 8081 Already in Use

Edit `.devcontainer/docker-compose.yml`:
```yaml
ports:
  - "8082:8081"  # Use 8082 instead
```

### glab Authentication Fails

**Manual authentication:**
```bash
# Create token in GitLab UI first
glab auth login --hostname gitlab.local:8081 --token glpat-xxxxx
```

### Can't Access GitLab from Dev Container

Ensure containers are on same network:
```bash
docker network inspect devcontainer-network
# Both 'gitlab' and 'devcontainer' should be listed
```

Test connectivity:
```bash
curl http://gitlab.local:8081/-/health
# Should return: {"status":"ok"}
```

## Architecture

```
┌─────────────────────────────────────────────────────┐
│              Docker Compose Network                  │
│                                                       │
│  ┌─────────────────┐      ┌──────────────────────┐ │
│  │  GitLab CE      │◄────►│  Dev Container       │ │
│  │  :8081          │      │  - glab CLI          │ │
│  │  - Git repos    │      │  - git, go, node     │ │
│  │  - API          │      │  - AI agent code     │ │
│  │  - Webhooks     │      │  - gitlab-runner     │ │
│  └─────────────────┘      └──────────────────────┘ │
│                                                       │
│  Host: http://localhost:8081                         │
└─────────────────────────────────────────────────────┘
```

## Next Steps

1. ✅ GitLab running locally
2. ✅ glab authenticated
3. ⏭️ Create test project
4. ⏭️ Develop AI code review agent
5. ⏭️ Configure webhooks to trigger agents
6. ⏭️ Build issue research agent

See the [Definitive GitLab Developer Guide](../docs/dev-guides/definitive-gitlab-developer-guide.md) for complete workflows and best practices.
