# GenAI Code Assist Dev Container

> **A complete development environment for AI-assisted coding with Claude, OpenAI, and popular VS Code AI extensions**

A production-ready dev container built on Ubuntu 24.04 LTS with full support for AI code assistants. Works on Linux, macOS (Intel & Apple Silicon), and Windows (WSL2).

## What's Included

### AI Code Assistants

| Tool | Type | Description |
|------|------|-------------|
| **Claude Code CLI** | Terminal | Anthropic's official CLI for Claude |
| **OpenAI CLI** | Terminal | OpenAI's official CLI |
| **Continue.dev** | VS Code Extension | Open-source AI assistant |
| **Cline** | VS Code Extension | Claude-powered coding |
| **RooCode** | VS Code Extension | Roo's AI assistant |
| **Claude Code** | VS Code Extension | Anthropic's official extension |

### Development Stack

| Component | Version | Notes |
|-----------|---------|-------|
| Ubuntu | 24.04 LTS | Stable base (support until 2029) |
| Node.js | 22.x LTS | Active LTS (support until 2027) |
| Python | 3.x | With anthropic, openai, langchain |
| Docker CLI | Latest | Via host socket |

## Quick Start

### Prerequisites

- Docker Desktop (or Docker Engine + Compose)
- VS Code with [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
- API keys (Anthropic and/or OpenAI)

### Setup in 4 Steps

**1. Clone and configure API keys**
```bash
git clone <this-repo>
cd GenAI-Code-Assist

# Copy and edit the environment file
cp .env.example .env
# Edit .env with your API keys
```

**2. Open in VS Code**
```bash
code .
```

**3. Open in Dev Container**
```
Ctrl+Shift+P → "Dev Containers: Reopen in Container"
```

**4. Wait for installation (~5-10 minutes first time)**

The container will:
- Build the Docker image (CLI tools, runtimes)
- Install all VS Code extensions automatically
- Display a welcome message when ready

### Choose Your AI Assistant

All AI extensions are installed, but you should **enable only ONE** to avoid conflicts:

```
Ctrl+Shift+P → "Profiles: Import Profile"
→ Select File → .devcontainer/profiles/
→ Choose: continue.code-profile, cline.code-profile, roocode.code-profile, or claude-code.code-profile
```

Or manually:
1. `Ctrl+Shift+P` → "Extensions: Show Installed Extensions"
2. Disable all AI assistants except your preferred one

## Using AI Assistants

### Terminal (CLI Tools)

```bash
# Claude Code CLI - interactive AI coding assistant
claude

# OpenAI CLI
openai api chat.completions.create -m gpt-4 -g user "Hello"

# Python with AI libraries
python3 -c "from anthropic import Anthropic; print('Ready!')"
```

### VS Code Extensions

After importing a profile, use your chosen assistant:

| Assistant | How to Activate |
|-----------|-----------------|
| Continue.dev | `Ctrl+L` to open chat, `Tab` for autocomplete |
| Cline | `Ctrl+Shift+P` → "Cline: Open" |
| RooCode | `Ctrl+Shift+P` → "Roo: Open" |
| Claude Code | `Ctrl+Shift+P` → "Claude: Open" |

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│  Dev Container                                               │
│                                                              │
│  CLI Tools (always available):                              │
│  ├── claude (Claude Code CLI)                               │
│  ├── openai (OpenAI CLI)                                    │
│  ├── node, npm, python3, git                                │
│  └── docker (via host socket)                               │
│                                                              │
│  VS Code Extensions (use profiles to enable one):           │
│  ├── Continue.dev                                           │
│  ├── Cline                                                  │
│  ├── RooCode                                                │
│  └── Claude Code                                            │
│                                                              │
│  Python Packages:                                           │
│  ├── anthropic                                              │
│  ├── openai                                                 │
│  └── langchain, langchain-anthropic, langchain-openai       │
└─────────────────────────────────────────────────────────────┘
         │
         ├── API Keys from .env
         └── Workspace mounted at /workspaces/GenAI-Exploration
```

## Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| Linux (x86_64) | Fully supported | Native Docker |
| macOS Intel | Fully supported | Docker Desktop |
| macOS Apple Silicon | Fully supported | Multi-arch build |
| Windows | Fully supported | Requires WSL2 backend |

## Configuration

### Environment Variables

Create a `.env` file (copy from `.env.example`):

```bash
# Required for AI assistants
ANTHROPIC_API_KEY=sk-ant-...
OPENAI_API_KEY=sk-...

# Optional - GitLab integration
GITLAB_TOKEN=glpat-...
```

### VS Code Profiles

Pre-configured profiles are in `.devcontainer/profiles/`:

| Profile | AI Assistant |
|---------|--------------|
| `continue.code-profile` | Continue.dev |
| `cline.code-profile` | Cline |
| `roocode.code-profile` | RooCode |
| `claude-code.code-profile` | Claude Code extension |

Import: `Ctrl+Shift+P` → "Profiles: Import Profile" → Select file

Switch: `Ctrl+Shift+P` → "Profiles: Switch Profile"

### GitLab Integration (Optional)

A local GitLab instance can be started for CI/CD testing:

```bash
# Start GitLab (from host or within container)
docker compose -f .devcontainer/docker-compose.yml --profile gitlab up -d

# Wait for GitLab to initialize (~3-5 minutes)
docker logs -f gitlab-local

# Access at http://localhost:8081
# Login: root / DevPassword123!
```

## File Structure

```
.
├── .devcontainer/
│   ├── devcontainer.json     # VS Code dev container config
│   ├── Dockerfile            # Container image definition
│   ├── docker-compose.yml    # Services (devcontainer + optional GitLab)
│   ├── profiles/             # VS Code profile exports
│   │   ├── continue.code-profile
│   │   ├── cline.code-profile
│   │   ├── roocode.code-profile
│   │   └── claude-code.code-profile
│   └── scripts/
│       └── post-create.sh    # Runs after container creation
├── .env.example              # Template for API keys
├── .gitignore
└── README.md
```

## Troubleshooting

### API Key Issues

```bash
# Check if keys are set
echo $ANTHROPIC_API_KEY
echo $OPENAI_API_KEY

# If empty, ensure .env file exists and rebuild container
```

### Extension Conflicts

If AI assistants behave unexpectedly:
1. `Ctrl+Shift+P` → "Extensions: Show Installed Extensions"
2. Ensure only ONE AI assistant is enabled
3. Reload window: `Ctrl+Shift+P` → "Developer: Reload Window"

### Docker Socket Permission Denied

```bash
# Check Docker GID on host
stat -c '%g' /var/run/docker.sock

# Add to .env
DOCKER_GID=<gid-from-above>

# Rebuild container
```

### Container Won't Start

```bash
# Clean rebuild
docker compose -f .devcontainer/docker-compose.yml down -v
docker compose -f .devcontainer/docker-compose.yml build --no-cache
docker compose -f .devcontainer/docker-compose.yml up -d
```

## Common Tasks

### Create a New Project

```bash
# Node.js
npm init -y
npm install express

# Python
python3 -m venv .venv
source .venv/bin/activate
pip install fastapi uvicorn
```

### Use Claude Code CLI

```bash
# Start interactive session
claude

# Or with a specific prompt
claude "Explain this codebase"
```

### Build AI Applications

```python
# Python example with Anthropic
from anthropic import Anthropic

client = Anthropic()  # Uses ANTHROPIC_API_KEY
message = client.messages.create(
    model="claude-sonnet-4-20250514",
    max_tokens=1024,
    messages=[{"role": "user", "content": "Hello!"}]
)
print(message.content)
```

```javascript
// Node.js example with OpenAI
import OpenAI from 'openai';

const openai = new OpenAI();  // Uses OPENAI_API_KEY
const completion = await openai.chat.completions.create({
    model: "gpt-4",
    messages: [{ role: "user", content: "Hello!" }]
});
console.log(completion.choices[0].message);
```

## Learn More

### AI Tools Documentation

- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code)
- [Anthropic API](https://docs.anthropic.com/)
- [OpenAI API](https://platform.openai.com/docs)
- [Continue.dev](https://continue.dev/docs)
- [LangChain](https://python.langchain.com/docs/)

### Core Technologies

- [Node.js Documentation](https://nodejs.org/docs/latest/api/)
- [Python Documentation](https://docs.python.org/3/)

### GitLab Resources (Optional)

- [GitLab Documentation](https://docs.gitlab.com/)
- [GitLab CLI (glab)](https://docs.gitlab.com/cli/)

## Contributing

This is a development environment template. Feel free to:
- Fork and customize for your needs
- Add additional AI tools and extensions
- Share improvements and configurations

## License

[Your License Here]

---

**Ready to code with AI?** Open in VS Code, reopen in container, and start building!
