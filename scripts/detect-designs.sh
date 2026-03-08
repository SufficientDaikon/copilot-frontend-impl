#!/bin/bash
INPUT=$(cat)
CWD=$(echo "$INPUT" | jq -r '.cwd // "."')
context_parts=()

# Design tokens
if [ -f "$CWD/ui-design/design-tokens.css" ]; then
  context_parts+=("Design system found: ui-design/design-tokens.css")
else
  context_parts+=("WARNING: No ui-design/ directory found. Provide the path to the design system.")
fi

# UX spec
if [ -f "$CWD/ux-spec.md" ]; then
  context_parts+=("UX specification found: ux-spec.md")
else
  context_parts+=("WARNING: No ux-spec.md found.")
fi

# Existing project
if [ -f "$CWD/package.json" ]; then
  context_parts+=("Existing package.json found — will integrate")

fi

# Detect git branch
BRANCH=$(git -C "$CWD" branch --show-current 2>/dev/null)
if [ -n "$BRANCH" ]; then context_parts+=("Git branch: $BRANCH"); fi

CONTEXT=$(printf '%s\n' "${context_parts[@]}" | paste -sd '|' -)
CONTEXT=$(echo "$CONTEXT" | sed 's/|/ | /g')
CONTEXT="$CONTEXT | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline and UI/UX lifecycle agents."
CONTEXT_ESCAPED=$(echo "$CONTEXT" | sed 's/"/\\"/g')

cat <<EOF
{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"$CONTEXT_ESCAPED"}}
EOF
