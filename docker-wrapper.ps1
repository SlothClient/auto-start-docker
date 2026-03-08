# Docker Desktop Auto-Start Wrapper
# Source this file in your PowerShell profile

function docker {
    $dockerDesktop = "C:\Program Files\Docker\Docker\Docker Desktop.exe"
    $timeout = 60

    function Test-DockerReady {
        $output = docker.exe info 2>&1
        return $LASTEXITCODE -eq 0
    }

    function Start-DockerDesktop {
        Write-Host "Starting Docker Desktop..."
        Start-Process $dockerDesktop -WindowStyle Hidden

        $elapsed = 0
        while (-not (Test-DockerReady)) {
            if ($elapsed -ge $timeout) {
                Write-Error "Docker failed to start within ${timeout}s"
                return $false
            }
            Start-Sleep -Seconds 2
            $elapsed += 2
            Write-Host "Waiting for Docker... ($elapsed/$timeout)"
        }
        Write-Host "Docker is ready!"
        return $true
    }

    if (-not (Test-DockerReady)) {
        if (-not (Start-DockerDesktop)) { return }
    }

    & docker.exe $args
}