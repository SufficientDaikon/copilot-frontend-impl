# copilot-frontend-impl

> **Part of [sdd-vscode-agents](https://github.com/SufficientDaikon/sdd-vscode-agents)** — install the full collection for the complete SDD pipeline + UI/UX lifecycle.

A VS Code Copilot agent plugin that turns approved UI designs into production-ready frontend code with pixel-perfect fidelity.

## What it does

The **frontend-impl** agent converts designs to code:
- Reads design tokens (colors, typography, spacing) from the UI design system
- Implements all pages, components, and interactions from the UX spec
- Builds responsive layouts matching wireframe breakpoints
- Creates a component library with proper state management
- Integrates with your existing frontend framework (React, Vue, Svelte, etc.)

## Hooks included

| Hook | Event | What it does |
|------|-------|-------------|
| **Design detection** | `SessionStart` | Auto-detects UI design system (design-tokens.css), UX spec, and existing framework config |
| **Auto-format** | `PostToolUse` | Runs Prettier on edited files after each code change (when Prettier is available) |

## Install

### Via Copilot CLI
```bash
copilot plugin install SufficientDaikon/copilot-frontend-impl
```

### Via VS Code settings

Clone the repo and add to your `settings.json`:
```json
"chat.plugins.paths": {
    "/path/to/copilot-frontend-impl": true
}
```

### Via local path
```bash
git clone https://github.com/SufficientDaikon/copilot-frontend-impl.git
copilot plugin install ./copilot-frontend-impl
```

## Usage

Switch to the **frontend-impl** agent in VS Code chat, then:
```
Implement the UI design in ui-design/ using the UX spec
```
**Expected output**: Production-ready frontend code with components, pages, and responsive layouts.

## Pipeline position

```
ui-design -> **frontend-impl** -> ux-testing
```

## Full collection

This agent works best as part of the full SDD + UI/UX pipeline. Install all 13 agents:

```bash
copilot plugin install SufficientDaikon/sdd-vscode-agents
```

See the [full collection](https://github.com/SufficientDaikon/sdd-vscode-agents) for documentation and the complete agent list.

## License

MIT
