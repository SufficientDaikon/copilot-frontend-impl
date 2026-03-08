$input = [Console]::In.ReadToEnd() | ConvertFrom-Json
if ($input.tool_name -in @("editFiles","createFile")) {
    if (Test-Path "node_modules\.bin\prettier.cmd") {
        $files = @()
        if ($input.tool_input.files) { $files = $input.tool_input.files }
        elseif ($input.tool_input.path) { $files = @($input.tool_input.path) }
        foreach ($f in $files) {
            if (Test-Path $f) { npx prettier --write $f 2>$null }
        }
    }
}
Write-Host '{"continue":true}'
