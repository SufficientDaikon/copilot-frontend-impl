#!/bin/bash
INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name')
if [ "$TOOL_NAME" = "editFiles" ] || [ "$TOOL_NAME" = "createFile" ]; then
  if command -v npx &>/dev/null && [ -f "node_modules/.bin/prettier" ]; then
    FILES=$(echo "$INPUT" | jq -r '.tool_input.files[]? // .tool_input.path // empty')
    for FILE in $FILES; do
      [ -f "$FILE" ] && npx prettier --write "$FILE" 2>/dev/null
    done
  fi
fi
echo '{"continue":true}'
