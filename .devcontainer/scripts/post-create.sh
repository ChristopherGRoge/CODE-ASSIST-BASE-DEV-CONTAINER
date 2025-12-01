#!/bin/bash
# =============================================================================
# Post-Create Script - Runs after container is created
# =============================================================================

set -e

echo ""
echo "=============================================="
echo "  GenAI Code Assist Dev Container"
echo "=============================================="
echo ""

# ---------------------------------------------------------------------------
# Display installed versions
# ---------------------------------------------------------------------------
echo "Installed Tools:"
echo "  Node.js:      $(node --version)"
echo "  npm:          $(npm --version)"
echo "  Python:       $(python3 --version 2>&1 | cut -d' ' -f2)"
echo "  Git:          $(git --version 2>&1 | cut -d' ' -f3)"
echo ""

# ---------------------------------------------------------------------------
# Check CLI tools
# ---------------------------------------------------------------------------
echo "AI CLI Tools:"
if command -v claude &> /dev/null; then
    echo "  Claude Code:  $(claude --version 2>/dev/null || echo 'installed')"
else
    echo "  Claude Code:  not found"
fi

if npm list -g openai &> /dev/null; then
    echo "  OpenAI SDK:   installed (npm)"
fi

if python3 -c "import anthropic" 2>/dev/null; then
    echo "  Anthropic:    installed (python)"
fi

if python3 -c "import openai" 2>/dev/null; then
    echo "  OpenAI:       installed (python)"
fi
echo ""

# ---------------------------------------------------------------------------
# Check API Keys
# ---------------------------------------------------------------------------
echo "API Keys:"
if [ -n "$ANTHROPIC_API_KEY" ]; then
    echo "  ANTHROPIC_API_KEY: configured (${ANTHROPIC_API_KEY:0:10}...)"
else
    echo "  ANTHROPIC_API_KEY: not set"
fi

if [ -n "$OPENAI_API_KEY" ]; then
    echo "  OPENAI_API_KEY:    configured (${OPENAI_API_KEY:0:10}...)"
else
    echo "  OPENAI_API_KEY:    not set"
fi
echo ""

# ---------------------------------------------------------------------------
# VS Code Profile Instructions
# ---------------------------------------------------------------------------
echo "=============================================="
echo "  AI Assistant Setup"
echo "=============================================="
echo ""
echo "All AI extensions are installed. To avoid conflicts,"
echo "use VS Code Profiles to enable ONE assistant at a time:"
echo ""
echo "  1. Press Ctrl+Shift+P (Cmd+Shift+P on Mac)"
echo "  2. Type 'Profiles: Create Profile'"
echo "  3. Name it after your preferred assistant"
echo "  4. Disable the other AI extensions in that profile"
echo ""
echo "Installed AI Extensions:"
echo "  - Continue.dev     (continue.continue)"
echo "  - Cline            (saoudrizwan.claude-dev)"
echo "  - RooCode          (rooveterinaryinc.roo-cline)"
echo "  - Claude Code      (anthropics.claude-code)"
echo ""
echo "CLI tools (always available in terminal):"
echo "  - claude           (Claude Code CLI)"
echo "  - openai           (OpenAI CLI)"
echo ""

# ---------------------------------------------------------------------------
# API Key Setup Reminder
# ---------------------------------------------------------------------------
if [ -z "$ANTHROPIC_API_KEY" ] || [ -z "$OPENAI_API_KEY" ]; then
    echo "=============================================="
    echo "  API Key Setup"
    echo "=============================================="
    echo ""
    echo "To use AI assistants, set your API keys:"
    echo ""
    echo "Option 1: Environment variables (recommended)"
    echo "  export ANTHROPIC_API_KEY=sk-ant-..."
    echo "  export OPENAI_API_KEY=sk-..."
    echo ""
    echo "Option 2: Create .env file in project root"
    echo "  cp .env.example .env"
    echo "  # Edit .env with your keys"
    echo ""
fi

echo "=============================================="
echo "  Ready to code!"
echo "=============================================="
echo ""
