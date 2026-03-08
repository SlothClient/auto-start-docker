# Docker Desktop Auto-Start Wrapper Installation Script
# Automatically configures shell wrappers for docker command

param(
    [Parameter(HelpMessage = "Specify shell: bash, powershell, cmd, or all")]
    [ValidateSet("bash", "powershell", "cmd", "all")]
    [string]$Shell = "all"
)

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Install-BashWrapper {
    $bashrcPaths = @(
        "$env:USERPROFILE\.bashrc",
        "$env:USERPROFILE\.bash_profile"
    )

    $sourceLine = "source `"$ScriptDir\docker-wrapper.sh`""

    foreach ($bashrc in $bashrcPaths) {
        if (Test-Path $bashrc) {
            $content = Get-Content $bashrc -Raw
            if ($content -match [regex]::Escape($sourceLine)) {
                Write-Host "Bash wrapper already installed in $bashrc" -ForegroundColor Yellow
                return
            }

            Add-Content $bashrc ""
            Add-Content $bashrc "# Docker auto-start wrapper"
            Add-Content $bashrc $sourceLine
            Write-Host "Bash wrapper installed to $bashrc" -ForegroundColor Green
            Write-Host "Run 'source ~/.bashrc' to activate" -ForegroundColor Cyan
            return
        }
    }

    # Create .bashrc if not found
    $bashrc = "$env:USERPROFILE\.bashrc"
    Set-Content $bashrc "# Bash profile"
    Add-Content $bashrc ""
    Add-Content $bashrc "# Docker auto-start wrapper"
    Add-Content $bashrc $sourceLine
    Write-Host "Created $bashrc with Docker wrapper" -ForegroundColor Green
}

function Install-PowerShellWrapper {
    $profilePath = $PROFILE.CurrentUserCurrentHost

    # Ensure profile directory exists
    $profileDir = Split-Path -Parent $profilePath
    if (-not (Test-Path $profileDir)) {
        New-Item -ItemType Directory -Path $profileDir -Force | Out-Null
    }

    $sourceLine = ". `"$ScriptDir\docker-wrapper.ps1`""

    if (Test-Path $profilePath) {
        $content = Get-Content $profilePath -Raw
        if ($content -match [regex]::Escape($sourceLine)) {
            Write-Host "PowerShell wrapper already installed in $profilePath" -ForegroundColor Yellow
            return
        }

        Add-Content $profilePath ""
        Add-Content $profilePath "# Docker auto-start wrapper"
        Add-Content $profilePath $sourceLine
    } else {
        Set-Content $profilePath "# PowerShell profile"
        Add-Content $profilePath ""
        Add-Content $profilePath "# Docker auto-start wrapper"
        Add-Content $profilePath $sourceLine
    }

    Write-Host "PowerShell wrapper installed to $profilePath" -ForegroundColor Green
    Write-Host "Run '. `$PROFILE' to activate" -ForegroundColor Cyan
}

function Install-CmdWrapper {
    $wrapperPath = Join-Path $ScriptDir "docker-wrapper.bat"

    Write-Host ""
    Write-Host "CMD wrapper options:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Option 1 - Add to PATH:" -ForegroundColor White
    Write-Host "  1. Open System Properties > Environment Variables"
    Write-Host "  2. Add '$ScriptDir' to your PATH"
    Write-Host "  3. Rename 'docker-wrapper.bat' to 'docker.bat' if needed"
    Write-Host ""
    Write-Host "Option 2 - Auto-run via Registry:" -ForegroundColor White

    $regCommand = "doskey docker=`"$wrapperPath`" `$*"
    Write-Host "  Registry key: HKCU\Software\Microsoft\Command Processor"
    Write-Host "  AutoRun value: $regCommand"
    Write-Host ""

    $setupReg = Read-Host "Set up AutoRun in registry? (y/n)"
    if ($setupReg -eq 'y') {
        $regPath = "HKCU:\Software\Microsoft\Command Processor"

        # Create registry key if not exists
        if (-not (Test-Path $regPath)) {
            New-Item -Path $regPath -Force | Out-Null
        }

        $existingValue = (Get-ItemProperty -Path $regPath -Name "AutoRun" -ErrorAction SilentlyContinue).AutoRun

        if ($existingValue) {
            if ($existingValue -match "docker-wrapper.bat") {
                Write-Host "CMD wrapper already configured in registry" -ForegroundColor Yellow
                return
            }
            $newValue = "$existingValue`n$regCommand"
        } else {
            $newValue = $regCommand
        }

        Set-ItemProperty -Path $regPath -Name "AutoRun" -Value $newValue -Force
        Write-Host "CMD wrapper installed to registry AutoRun" -ForegroundColor Green
        Write-Host "Open a new CMD window to activate" -ForegroundColor Cyan
    }
}

# Main installation logic
Write-Host ""
Write-Host "======================================" -ForegroundColor Magenta
Write-Host "  Docker Desktop Auto-Start Wrapper  " -ForegroundColor Magenta
Write-Host "======================================" -ForegroundColor Magenta
Write-Host ""

if ($Shell -eq "all") {
    Write-Host "Installing for all shells..." -ForegroundColor Cyan
    Write-Host ""

    Write-Host "[1/3] Installing Bash wrapper..." -ForegroundColor White
    Install-BashWrapper
    Write-Host ""

    Write-Host "[2/3] Installing PowerShell wrapper..." -ForegroundColor White
    Install-PowerShellWrapper
    Write-Host ""

    Write-Host "[3/3] Installing CMD wrapper..." -ForegroundColor White
    Install-CmdWrapper
} else {
    switch ($Shell) {
        "bash" { Install-BashWrapper }
        "powershell" { Install-PowerShellWrapper }
        "cmd" { Install-CmdWrapper }
    }
}

Write-Host ""
Write-Host "Installation complete!" -ForegroundColor Green
Write-Host ""
Write-Host "To verify: Close Docker Desktop, then run 'docker ps' in a new terminal." -ForegroundColor Cyan