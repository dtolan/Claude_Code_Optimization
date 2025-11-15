# Claude Code Optimization Framework - Setup Script (Windows)
# Version 1.0.0

param(
    [switch]$Full,
    [switch]$CommandsOnly,
    [switch]$TemplatesOnly,
    [switch]$Yes
)

Write-Host "Claude Code Optimization Framework v1.0.0" -ForegroundColor Cyan
Write-Host ("=" * 60)
Write-Host ""

# Get the script directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$CommandsSource = Join-Path $ScriptDir "commands"
$TemplatesSource = Join-Path $ScriptDir "templates"
$AgentsSource = Join-Path $ScriptDir "agents"

$ClaudeDir = Join-Path $env:USERPROFILE ".claude"
$CommandsTarget = Join-Path $ClaudeDir "commands"
$AgentsTarget = Join-Path $ClaudeDir "agents"

# Check if source directories exist
if (-not (Test-Path $CommandsSource)) {
    Write-Host "Error: Commands directory not found" -ForegroundColor Red
    Write-Host "Please run this script from the repository root." -ForegroundColor Yellow
    exit 1
}

# Create .claude directory if needed
if (-not (Test-Path $ClaudeDir)) {
    Write-Host "Creating .claude directory: $ClaudeDir" -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $ClaudeDir -Force | Out-Null
}

# Determine what to install
$InstallCommands = $false
$InstallTemplates = $false
$InstallAgents = $false

if ($CommandsOnly) {
    $InstallCommands = $true
} elseif ($TemplatesOnly) {
    $InstallTemplates = $true
} elseif ($Full) {
    $InstallCommands = $true
    $InstallTemplates = $true
    $InstallAgents = $true
} else {
    # Interactive mode
    Write-Host "What would you like to install?" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  1. Commands only (slash commands like /optimize)" -ForegroundColor White
    Write-Host "  2. Templates only (CLAUDE.md optimization rules)" -ForegroundColor White
    Write-Host "  3. Full installation (commands + templates + agents)" -ForegroundColor White
    Write-Host ""

    if ($Yes) {
        $choice = "3"
    } else {
        $choice = Read-Host "Enter choice (1-3) [default: 3]"
        if ([string]::IsNullOrWhiteSpace($choice)) {
            $choice = "3"
        }
    }

    switch ($choice) {
        "1" { $InstallCommands = $true }
        "2" { $InstallTemplates = $true }
        "3" {
            $InstallCommands = $true
            $InstallTemplates = $true
            $InstallAgents = $true
        }
        default {
            Write-Host "Invalid choice. Exiting." -ForegroundColor Red
            exit 1
        }
    }
}

Write-Host ""
$ComponentsInstalled = 0

# Install Commands
if ($InstallCommands) {
    Write-Host "Installing slash commands..." -ForegroundColor Cyan

    if (-not (Test-Path $CommandsTarget)) {
        New-Item -ItemType Directory -Path $CommandsTarget -Force | Out-Null
    }

    $CommandFiles = Get-ChildItem -Path $CommandsSource -Filter "*.md" | Where-Object { $_.Name -ne "README.md" }

    foreach ($File in $CommandFiles) {
        $TargetPath = Join-Path $CommandsTarget $File.Name

        if (Test-Path $TargetPath) {
            Write-Host "  [UPDATE] $($File.BaseName)" -ForegroundColor Yellow
        } else {
            Write-Host "  [NEW]    $($File.BaseName)" -ForegroundColor Green
        }

        Copy-Item -Path $File.FullName -Destination $TargetPath -Force
    }

    Write-Host "  Installed $($CommandFiles.Count) commands" -ForegroundColor Green
    $ComponentsInstalled++
    Write-Host ""
}

# Install Templates
if ($InstallTemplates) {
    Write-Host "Installing optimization templates..." -ForegroundColor Cyan

    $UserClaude = Join-Path $ClaudeDir "CLAUDE.md"
    $SettingsJson = Join-Path $ClaudeDir "settings.json"

    # Backup existing CLAUDE.md if it exists
    if (Test-Path $UserClaude) {
        $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
        $backupPath = "$UserClaude.backup.$timestamp"
        Copy-Item -Path $UserClaude -Destination $backupPath
        Write-Host "  [BACKUP] Existing CLAUDE.md -> $backupPath" -ForegroundColor Yellow
    }

    # Install user-CLAUDE.md
    $UserTemplate = Join-Path $TemplatesSource "user-CLAUDE.md"
    if (Test-Path $UserTemplate) {
        Copy-Item -Path $UserTemplate -Destination $UserClaude -Force
        Write-Host "  [INSTALL] CLAUDE.md (user-level optimization rules)" -ForegroundColor Green
    }

    # Backup existing settings.json if it exists
    if (Test-Path $SettingsJson) {
        $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
        $backupPath = "$SettingsJson.backup.$timestamp"
        Copy-Item -Path $SettingsJson -Destination $backupPath
        Write-Host "  [BACKUP] Existing settings.json -> $backupPath" -ForegroundColor Yellow
    }

    # Install settings.json
    $SettingsTemplate = Join-Path $TemplatesSource "settings.json"
    if (Test-Path $SettingsTemplate) {
        Copy-Item -Path $SettingsTemplate -Destination $SettingsJson -Force
        Write-Host "  [INSTALL] settings.json (Plan Mode enabled)" -ForegroundColor Green
    }

    $ComponentsInstalled++
    Write-Host ""
}

# Install Agents
if ($InstallAgents) {
    Write-Host "Installing subagents..." -ForegroundColor Cyan

    if (Test-Path $AgentsSource) {
        if (-not (Test-Path $AgentsTarget)) {
            New-Item -ItemType Directory -Path $AgentsTarget -Force | Out-Null
        }

        $AgentFiles = Get-ChildItem -Path $AgentsSource -Filter "*.md" | Where-Object { $_.Name -ne "README.md" }

        foreach ($File in $AgentFiles) {
            $TargetPath = Join-Path $AgentsTarget $File.Name

            if (Test-Path $TargetPath) {
                Write-Host "  [UPDATE] $($File.BaseName)" -ForegroundColor Yellow
            } else {
                Write-Host "  [NEW]    $($File.BaseName)" -ForegroundColor Green
            }

            Copy-Item -Path $File.FullName -Destination $TargetPath -Force
        }

        Write-Host "  Installed $($AgentFiles.Count) agents" -ForegroundColor Green
        $ComponentsInstalled++
    }
    Write-Host ""
}

# Summary
Write-Host ("=" * 60) -ForegroundColor Cyan
Write-Host "Installation Complete!" -ForegroundColor Green
Write-Host ("=" * 60) -ForegroundColor Cyan
Write-Host ""

if ($InstallCommands) {
    Write-Host "Slash Commands Installed:" -ForegroundColor Cyan
    Write-Host "  /optimize          - Analyze token efficiency" -ForegroundColor White
    Write-Host "  /review-quick      - Fast code review" -ForegroundColor White
    Write-Host "  /commit-semantic   - Generate commit messages" -ForegroundColor White
    Write-Host "  /estimate-cost     - Estimate token costs" -ForegroundColor White
    Write-Host ""
}

if ($InstallTemplates) {
    Write-Host "Optimization Rules Installed:" -ForegroundColor Cyan
    Write-Host "  CLAUDE.md          - User-level optimization (~40-80% savings)" -ForegroundColor White
    Write-Host "  settings.json      - Plan Mode enabled by default" -ForegroundColor White
    Write-Host ""
}

if ($InstallAgents) {
    Write-Host "Subagents Installed:" -ForegroundColor Cyan
    Write-Host "  code-reviewer      - Security & quality review" -ForegroundColor White
    Write-Host "  cost-optimizer     - Token usage analysis" -ForegroundColor White
    Write-Host "  test-helper        - Test generation" -ForegroundColor White
    Write-Host ""
}

Write-Host "Installation Location:" -ForegroundColor Cyan
Write-Host "  $ClaudeDir" -ForegroundColor Gray
Write-Host ""

Write-Host "IMPORTANT: Restart Required" -ForegroundColor Yellow
Write-Host ("=" * 60) -ForegroundColor Yellow
Write-Host "To enable these changes, you MUST:" -ForegroundColor Yellow
Write-Host "  1. Close VS Code completely (File -> Exit)" -ForegroundColor Yellow
Write-Host "  2. Reopen VS Code" -ForegroundColor Yellow
Write-Host "  3. Start Claude Code" -ForegroundColor Yellow
Write-Host ("=" * 60) -ForegroundColor Yellow
Write-Host ""

Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "  1. Restart VS Code (critical!)" -ForegroundColor White
if ($InstallCommands) {
    Write-Host "  2. Type /help to see your new commands" -ForegroundColor White
}
if ($InstallTemplates) {
    Write-Host "  3. Type /memory to verify CLAUDE.md is loaded" -ForegroundColor White
}
Write-Host "  4. Try /optimize to analyze your conversations" -ForegroundColor White
Write-Host ""
Write-Host "Documentation: https://github.com/dtolan/Claude_Code_Optimization" -ForegroundColor Gray
Write-Host ""

# Usage help
if (-not $Yes -and -not $Full -and -not $CommandsOnly -and -not $TemplatesOnly) {
    Write-Host "Tip: For automated installation, use:" -ForegroundColor Gray
    Write-Host "  .\setup.ps1 -Full     # Install everything" -ForegroundColor Gray
    Write-Host "  .\setup.ps1 -CommandsOnly  # Just commands" -ForegroundColor Gray
    Write-Host ""
}
