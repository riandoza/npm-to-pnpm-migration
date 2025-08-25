# Migrate NPM Prevention to PNPM Command

A smart shell script that intercepts npm/npx commands and provides instant pnpm equivalents with contextual suggestions.
Designed for seamless npm-to-pnpm migration with AI-friendly automation.

## Overview

This script overrides the `npm` and `npx` commands to enforce pnpm usage across your development workflow, while still allowing global npm installations when necessary.

## Quick Start

### Clone from GitHub

```bash
# Clone the repository
git clone https://github.com/riandoza/npm-to-pnpm-migration.git

# Copy script to your shell config directory
mkdir -p ~/.config/shell
cp npm-to-pnpm-migration/npm-prevention.sh ~/.config/shell/

# Add to your shell profile (.zshrc or .bashrc)
echo '[[ -f ~/.config/shell/npm-prevention.sh ]] && source ~/.config/shell/npm-prevention.sh' >> ~/.zshrc

# Reload your shell
source ~/.zshrc
```

## Features

- 🚫 **Blocks all npm commands** except `npm install -g <package>`
- 🚫 **Blocks all npx commands** with pnpm exec/dlx suggestions
- 💡 **Smart command suggestions** with exact pnpm equivalents
- 🔍 **Pattern matching** for common development tools
- 📖 **Migration guides** for quick reference
- ⚠️ **Global install allowance** for system-wide packages

## Demo

![npm-to-pnpm-demo](./demo.jpg)

*Example showing how the script intercepts npm commands and provides helpful pnpm alternatives*

## Installation

1. **Create the script directory:**

   ```bash
   mkdir -p ~/.config/shell
   ```

2. **Copy the npm-prevention.sh script** to `~/.config/shell/npm-prevention.sh`

3. **Source the script in your shell:**

   **For Zsh (.zshrc):**

   ```bash
   # NPM Prevention - must be at end to override PATH binaries
   [[ -f ~/.config/shell/npm-prevention.sh ]] && source ~/.config/shell/npm-prevention.sh
   ```

   **For Bash (.bashrc):**

   ```bash
   # NPM Prevention - must be at end to override PATH binaries
   [[ -f ~/.config/shell/npm-prevention.sh ]] && source ~/.config/shell/npm-prevention.sh
   ```

4. **Reload your shell:**

   ```bash
   source ~/.zshrc  # or source ~/.bashrc
   ```

## Usage Examples

### NPM Command Blocking

```bash
# ❌ Blocked with suggestion
$ npm install lodash
❌ Use 'pnpm add lodash' instead
💡 Exact command: pnpm add lodash

# ❌ Blocked with dev dependency suggestion
$ npm install --save-dev TypeScript
❌ Use 'pnpm add -D TypeScript' instead
💡 Exact command: pnpm add -D TypeScript

# ✅ Allowed (global installs)
$ npm install -g nodemon
⚠️ Using npm for global install (allowed)
```

### NPX Command Blocking

```bash
# ❌ Blocked with pnpm dlx suggestion
$ npx create-react-app my-app
❌ npx command blocked. Use pnpm equivalents instead!
💡 Exact command: pnpm dlx create-react-app my-app

# ❌ Blocked with smart suggestions
$ npx jest
❌ npx command blocked. Use pnpm equivalents instead!
💡 If installed locally: pnpm exec jest
💡 If not installed: pnpm dlx jest
```

## Command Mappings

### NPM to PNPM

| NPM Command | PNPM Equivalent | Description |
|-------------|----------------|-------------|
| `npm install` | `pnpm install` | Install dependencies |
| `npm install <pkg>` | `pnpm add <pkg>` | Add package |
| `npm install --save-dev <pkg>` | `pnpm add -D <pkg>` | Add dev dependency |
| `npm install -D <pkg>` | `pnpm add -D <pkg>` | Add dev dependency (short) |
| `npm uninstall <pkg>` | `pnpm remove <pkg>` | Remove package |
| `npm run <script>` | `pnpm <script>` | Run script (shorter syntax) |
| `npm update` | `pnpm update` | Update dependencies |
| `npm list` | `pnpm list` | List packages |
| `npm audit` | `pnpm audit` | Security audit |
| `npm outdated` | `pnpm outdated` | Check outdated packages |
| `npm install -g <pkg>` | `npm install -g <pkg>` | ✅ **Allowed** (global) |

### NPX to PNPM

| NPX Command | PNPM Equivalent | Use Case |
|-------------|----------------|----------|
| `npx <command>` | `pnpm exec <command>` | Run project dependency |
| `npx <package>` | `pnpm dlx <package>` | One-time execution |
| `npx create-react-app` | `pnpm dlx create-react-app` | Project generators |
| `npx --package <pkg> <cmd>` | `pnpm dlx --package <pkg> <cmd>` | Package-specific commands |

## Smart Pattern Recognition

The script provides intelligent suggestions based on command patterns:

### Create Commands

```bash
$ npx create-next-app
💡 Exact command: pnpm dlx create-next-app
📖 Use 'pnpm dlx' for one-time package runners
```

### Development Tools

```bash
$ npx eslint
💡 If installed locally: pnpm exec eslint
💡 If not installed: pnpm dlx eslint
📖 Use 'pnpm exec' for project dependencies, 'pnpm dlx' for one-time runs
```

## Key Differences

### PNPM Exec vs DLX

- **`pnpm exec`**: Runs commands from project dependencies
- **`pnpm dlx`**: Downloads and runs packages without installing permanently

### Useful PNPM Options

```bash
--recursive, -r      # Run in all workspace projects
--filter <pattern>   # Select specific packages
--parallel          # Run in parallel across packages
--shell-mode, -c    # Run inside a shell
```

## Why Use PNPM

• Faster installation with content-addressable storage
• Efficient disk space usage (saves ~30%+ space)
• Strict package structure prevents phantom dependencies

## Why Use This Script

1. **Prevent Accidents**: Avoid accidentally using npm in pnpm projects
2. **Enforce Consistency**: Maintain consistent package manager usage across teams
3. **Learning Aid**: Helps developers learn pnpm equivalents
4. **Migration Tool**: Smooth transition from npm to pnpm workflows

## Requirements

- **Shell**: Bash or Zsh
- **Node.js**: Node version v18+
- **PNPM**: Must be installed and available in PATH
- **Volta** (optional): For Node.js and pnpm version management

## Compatibility

- ✅ **macOS**: Tested with Zsh
- ✅ **Linux**: Compatible with Bash/Zsh
- ✅ **Windows**: WSL with Bash/Zsh

## Troubleshooting

### Script Not Working

1. **Check sourcing order**: Script must be sourced AFTER PATH setup
2. **Verify file permissions**: `chmod +x ~/.config/shell/npm-prevention.sh`
3. **Clear hash cache**: `hash -d npm npx`

### Global Installs Still Blocked

Ensure you're using the exact syntax:

```bash
# ✅ Correct
npm install -g package-name
npm i -g package-name

# ❌ Won't work
npm install package-name -g
npm install --global package-name
```

## Customization

You can modify the script to:

- Add more command patterns
- Change suggestion messages
- Customize allowed npm commands
- Add organization-specific package managers

## Contributing

This script is designed to be simple and maintainable. When adding features:

1. Keep pattern matching simple and readable
2. Provide clear, actionable suggestions
3. Test with common development workflows
4. Maintain compatibility with existing shells

## License

MIT License - Feel free to modify and distribute

---

**Note**: This script is part of a development environment setup that includes Volta for Node.js management and pnpm as the preferred package manager. It's designed to help teams maintain consistency while transitioning from npm to pnpm workflows.
