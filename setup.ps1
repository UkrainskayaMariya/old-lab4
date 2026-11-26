git config core.hooksPath .githooks

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

if (Get-Command chmod -ErrorAction SilentlyContinue) {
    chmod +x .githooks/pre-commit
}

Write-Host "Git hooks activated."