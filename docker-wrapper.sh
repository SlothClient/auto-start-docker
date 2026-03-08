# Docker Desktop Auto-Start Wrapper
# Source this file in your .bashrc or .bash_profile

docker() {
    local DOCKER_DESKTOP="/c/Program Files/Docker/Docker/Docker Desktop.exe"
    local TIMEOUT=60

    _docker_ready() {
        command docker info >/dev/null 2>&1
    }

    _start_docker() {
        echo "Starting Docker Desktop..."
        cmd.exe /c start "" "\"$DOCKER_DESKTOP\"" 2>/dev/null

        local elapsed=0
        while ! _docker_ready; do
            if [ $elapsed -ge $TIMEOUT ]; then
                echo "Error: Docker failed to start within ${TIMEOUT}s" >&2
                return 1
            fi
            sleep 2
            elapsed=$((elapsed + 2))
            echo "Waiting for Docker... ($elapsed/$TIMEOUT)"
        done
        echo "Docker is ready!"
    }

    _docker_ready || _start_docker || return $?

    command docker "$@"
}