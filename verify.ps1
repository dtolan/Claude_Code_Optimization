# Claude Code Optimization Framework - Verification Script (Windows)
# Version 1.0.0

Write-Host "Claude Code Optimization Framework - Installation Verification" -ForegroundColor Cyan
Write-Host ("=" * 70)
Write-Host ""

$ClaudeDir = Join-Path $env:USERPROFILE ".claude"
$CommandsDir = Join-Path $ClaudeDir "commands"
$AgentsDir = Join-Path $ClaudeDir "agents"
$ClaudeMd = Join-Path $ClaudeDir "CLAUDE.md"
$SettingsJson = Join-Path $ClaudeDir "settings.json"

$AllChecks = @()
$PassedChecks = 0
$FailedChecks = 0

function Add-Check {
    param([string]$Name, [bool]$Passed, [string]$Message)

    $script:AllChecks += @{Name=$Name; Passed=$Passed; Message=$Message}

    if ($Passed) {
        Write-Host " ✅ $Name" -ForegroundColor Green
        if ($Message) {
            Write-Host "    $Message" -ForegroundColor Gray
        }
        $script:PassedChecks++
    } else {
        Write-Host " ❌ $Name" -ForegroundColor Red
        if ($Message) {
            Write-Host "    $Message" -ForegroundColor Yellow
        }
        $script:FailedChecks++
    }
}

# Check 1: .claude directory exists
if (Test-Path $ClaudeDir) {
    Add-Check ".claude directory" $true $ClaudeDir
} else {
    Add-Check ".claude directory" $false "Directory not found. Run setup script."
}

Write-Host ""

# Check 2: Commands directory
if (Test-Path $CommandsDir) {
    $CommandFiles = Get-ChildItem -Path $CommandsDir -Filter "*.md" -ErrorAction SilentlyContinue
    if ($CommandFiles.Count -gt 0) {
        Add-Check "Slash commands" $true "$($CommandFiles.Count) commands found"

        # List commands
        foreach ($cmd in $CommandFiles) {
            Write-Host "      /$($cmd.BaseName)" -ForegroundColor Gray
        }
    } else {
        Add-Check "Slash commands" $false "No command files found"
    }
} else {
    Add-Check "Slash commands" $false "Commands directory not found"
}

Write-Host ""

# Check 3: CLAUDE.md
if (Test-Path $ClaudeMd) {
    $content = Get-Content $ClaudeMd -Raw
    $tokenEstimate = [Math]::Round($content.Length / 4)
    Add-Check "CLAUDE.md (optimization rules)" $true "~$tokenEstimate tokens"

    if ($tokenEstimate -gt 10000) {
        Write-Host "    ⚠️ File is large. Consider using minimal template." -ForegroundColor Yellow
    }
} else {
    Add-Check "CLAUDE.md (optimization rules)" $false "File not found. Run: .\setup.ps1 -Full"
}

Write-Host ""

# Check 4: settings.json
if (Test-Path $SettingsJson) {
    $settings = Get-Content $SettingsJson -Raw | ConvertFrom-Json -ErrorAction SilentlyContinue

    if ($settings.permissions.defaultMode -eq "plan") {
        Add-Check "Plan Mode configuration" $true "Enabled by default"
    } else {
        Add-Check "Plan Mode configuration" $false "Not configured or set to different mode"
    }
} else {
    Add-Check "settings.json" $false "File not found. Run: .\setup.ps1 -Full"
}

Write-Host ""

# Check 5: Agents
if (Test-Path $AgentsDir) {
    $AgentFiles = Get-ChildItem -Path $AgentsDir -Filter "*.md" -ErrorAction SilentlyContinue
    if ($AgentFiles.Count -gt 0) {
        Add-Check "Subagents" $true "$($AgentFiles.Count) agents found"

        # List agents
        foreach ($agent in $AgentFiles) {
            Write-Host "      $($agent.BaseName)" -ForegroundColor Gray
        }
    } else {
        Add-Check "Subagents" $false "No agent files found"
    }
} else {
    Add-Check "Subagents" $false "Agents directory not found (optional)"
}

Write-Host ""
Write-Host ("=" * 70) -ForegroundColor Cyan

# Summary
Write-Host ""
Write-Host "Verification Summary:" -ForegroundColor Cyan
Write-Host "  Passed: $PassedChecks" -ForegroundColor Green
Write-Host "  Failed: $FailedChecks" -ForegroundColor $(if ($FailedChecks -gt 0) { "Red" } else { "Green" })
Write-Host ""

if ($FailedChecks -eq 0) {
    Write-Host "🎉 All checks passed!" -ForegroundColor Green
    Write-Host ""
    Write-Host "⚠️  IMPORTANT: Have you restarted VS Code?" -ForegroundColor Yellow
    Write-Host "   Commands only work after VS Code restart!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "  1. Restart VS Code if you haven't already"
    Write-Host "  2. Type /help in Claude Code to see commands"
    Write-Host "  3. Type /memory to verify CLAUDE.md is loaded"
    Write-Host "  4. Try /optimize to test optimization"
} else {
    Write-Host "⚠️  Some checks failed." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To fix:" -ForegroundColor Cyan
    Write-Host "  Run: .\setup.ps1 -Full" -ForegroundColor White
    Write-Host "  Then restart VS Code" -ForegroundColor White
}

Write-Host ""
Write-Host "Documentation: https://github.com/dtolan/Claude_Code_Optimization" -ForegroundColor Gray
Write-Host ""
