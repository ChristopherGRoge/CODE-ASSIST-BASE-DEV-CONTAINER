# Welcome to GenAI Code Assist Dev Container

```
   ____            _    ___    ____          _        _            _     _
  / ___| ___ _ __ / \  |_ _|  / ___|___   __| | ___  / \   ___ ___(_)___| |_
 | |  _ / _ \ '_ \ /\ \  | |  | |   / _ \ / _` |/ _ \/  \  / __/ __| / __| __|
 | |_| |  __/ | | / __ \ | |  | |__| (_) | (_| |  __/ /\ \ \__ \__ \ \__ \ |_
  \____|\___|_| |_/_/  \_\___|  \____\___/ \__,_|\___/_/  \_\|___/___/_|___/\__|
```

## Quick Start

### 1. Choose Your AI Assistant

All AI extensions are installed but **disabled by default** to avoid conflicts.
Import a profile to enable your preferred assistant:

```
Ctrl+Shift+P  →  "Profiles: Import Profile"  →  Select file from .devcontainer/profiles/
```

| Profile | AI Assistant |
|---------|--------------|
| `continue.code-profile` | Continue.dev |
| `cline.code-profile` | Cline |
| `roocode.code-profile` | RooCode |
| `claude-code.code-profile` | Claude Code |

### 2. Set API Keys (if not already configured)

```bash
# Check if keys are set
echo $ANTHROPIC_API_KEY
echo $OPENAI_API_KEY

# If empty, set them:
export ANTHROPIC_API_KEY=sk-ant-...
export OPENAI_API_KEY=sk-...
```

Or create a `.env` file in the project root (copy from `.env.example`).

### 3. Start Coding!

**Terminal (CLI tools always available):**
```bash
claude                    # Interactive Claude Code CLI
claude "Explain this code"  # Quick prompt
openai api chat.completions.create -m gpt-4 -g user "Hello"
```

**VS Code Extension:**
Use your imported profile's AI assistant via Command Palette or sidebar.

---

## What's Included

| Tool | Command | Description |
|------|---------|-------------|
| **Claude Code CLI** | `claude` | Anthropic's official CLI |
| **OpenAI CLI** | `openai` | OpenAI's official CLI |
| **Python 3** | `python3` | With anthropic, openai, langchain |
| **Node.js 22** | `node` | Active LTS (until 2027) |
| **Docker CLI** | `docker` | Container operations via host socket |

---

## AI Extensions

Import **ONE** profile at a time to avoid conflicts:

- **Continue.dev** - Open-source AI assistant (`Ctrl+L`)
- **Cline** - Claude-powered coding assistant
- **RooCode** - Roo's AI assistant
- **Claude Code** - Anthropic's official VS Code extension

---

## Python AI Libraries

```python
from anthropic import Anthropic
from openai import OpenAI
from langchain_anthropic import ChatAnthropic
from langchain_openai import ChatOpenAI
```

---

## Need Help?

- Full documentation: [README.md](README.md)
- Troubleshooting: [README.md#troubleshooting](README.md#troubleshooting)
- Report issues: [GitHub Issues](https://github.com/anthropics/claude-code/issues)

---

*Close this tab anytime. It will reopen when you restart the container.*
