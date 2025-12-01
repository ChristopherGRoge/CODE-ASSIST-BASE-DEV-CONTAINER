# VS Code Profiles for AI Assistants

This directory contains pre-configured VS Code profiles, each optimized for a specific AI code assistant.

## Why Use Profiles?

Running multiple AI assistants simultaneously causes conflicts:
- Competing autocomplete suggestions
- Overlapping keybindings
- Context confusion
- Performance overhead

**Solution**: Use VS Code Profiles to enable ONE assistant at a time.

## Available Profiles

| Profile | AI Assistant | Best For |
|---------|--------------|----------|
| `continue.code-profile` | Continue.dev | Open-source, customizable |
| `cline.code-profile` | Cline | Claude-powered coding |
| `roocode.code-profile` | RooCode | Roo's AI assistant |
| `claude-code.code-profile` | Claude Code (extension) | Anthropic's official extension |

## How to Import a Profile

### Method 1: Command Palette
1. Press `Ctrl+Shift+P` (or `Cmd+Shift+P` on Mac)
2. Type "Profiles: Import Profile"
3. Select "Select File..."
4. Navigate to `.devcontainer/profiles/`
5. Choose your preferred profile (e.g., `cline.code-profile`)

### Method 2: Gear Menu
1. Click the gear icon (bottom-left)
2. Select "Profiles" → "Import Profile..."
3. Choose a profile file

## Switching Between Profiles

Once profiles are imported:

1. Press `Ctrl+Shift+P`
2. Type "Profiles: Switch Profile"
3. Select your desired profile

Or use the profile indicator in the bottom-left corner.

## CLI Tools (Always Available)

Regardless of which profile is active, these CLI tools work in the terminal:

```bash
# Claude Code CLI
claude

# OpenAI CLI
openai
```

## Creating Your Own Profile

1. Set up VS Code exactly how you want it
2. Enable only the extensions you need
3. `Ctrl+Shift+P` → "Profiles: Export Profile"
4. Save to this directory

## Notes

- Extensions are installed once, profiles control which are active
- Switching profiles is instant (no re-downloading)
- Settings and keybindings are profile-specific
- The "Default" profile has all AI assistants disabled
