$input = [Console]::In.ReadToEnd() | ConvertFrom-Json
$cwd = if ($input.cwd) { $input.cwd } else { Get-Location }
$contextParts = @()

if (Test-Path "$cwd\ui-design\design-tokens.css") {
    $contextParts += "Design system found: ui-design/design-tokens.css"
}
else { $contextParts += "WARNING: No ui-design/ directory found. Provide the path to the design system." }

if (Test-Path "$cwd\ux-spec.md") {
    $contextParts += "UX specification found: ux-spec.md"
}
else { $contextParts += "WARNING: No ux-spec.md found." }

if (Test-Path "$cwd\package.json") {
    $contextParts += "Existing package.json found — will integrate"
}

$branch = git -C $cwd branch --show-current 2>$null
if ($branch) { $contextParts += "Git branch: $branch" }

$context = $contextParts -join " | "
$context += " | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline and UI/UX lifecycle agents."

$output = @{ hookSpecificOutput = @{ hookEventName = "SessionStart"; additionalContext = $context } } | ConvertTo-Json -Depth 3 -Compress
Write-Host $output
