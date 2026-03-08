# Docker Desktop Auto-Start Wrapper

Automatically starts Docker Desktop when you run a docker command.

## Features

- Auto-detect if Docker Desktop is running
- Silently start Docker Desktop in background
- Wait for Docker daemon to be ready
- Support multiple shells: Git Bash, WSL, PowerShell, CMD

## Quick Start

### Method 1: Use Install Script (Recommended)

```powershell
# Run in PowerShell (as Admin for CMD support)
.\install.ps1
```

The install script will:
- Configure Git Bash (`~/.bashrc`)
- Configure PowerShell (`$PROFILE`)
- Offer CMD AutoRun setup via registry

### Method 2: Manual Install

**Git Bash / WSL** - Add to `~/.bashrc`:

```bash
source /d/my-devs/auto-start-docker/docker-wrapper.sh
```

**PowerShell** - Add to `$PROFILE`:

```powershell
. D:\my-devs\auto-start-docker\docker-wrapper.ps1
```

**CMD** - Add to PATH or use install script for registry AutoRun.

## Verify

1. Close Docker Desktop (right-click tray icon -> Quit)
2. Open a new terminal
3. Run `docker ps`
4. You should see "Starting Docker Desktop..." then wait for Docker to be ready

## Files

| File | Description |
|------|-------------|
| `docker-wrapper.sh` | Bash/Zsh wrapper (Git Bash, WSL) |
| `docker-wrapper.ps1` | PowerShell wrapper |
| `docker-wrapper.bat` | CMD wrapper |
| `install.ps1` | One-click install script |

## Configuration

### Timeout

Default timeout is 60 seconds. Modify `TIMEOUT` variable in each script:

```bash
# docker-wrapper.sh
local TIMEOUT=120
```

```powershell
# docker-wrapper.ps1
$timeout = 120
```

### Docker Desktop Path

If Docker Desktop is installed in a custom location, modify `DOCKER_DESKTOP` variable.

## Uninstall

Remove the source/dot line from:
- Bash: `~/.bashrc`
- PowerShell: `$PROFILE`
- CMD: Registry AutoRun in `HKCU\Software\Microsoft\Command Processor`

## License

MIT