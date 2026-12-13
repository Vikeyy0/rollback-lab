#!/bin/bash
set -eu

name=rollback-lab-app
image=$1

health() {
    for i in {1..30}; do
        status=$(docker inspect -f '{{.State.Health.Status}}' "$name") || return 1
        echo "Health check: $status"

        case "$status" in
            healthy) return 0 ;;
            unhealthy) return 1 ;;
        esac

        sleep 1
    done
    return 1
}

run_app() {
    docker run -d --name "$name" \
        -p 127.0.0.1:8081:8080 "$1"
}

previous=""

if docker container inspect "$name" >/dev/null 2>&1; then
    health || exit 1
    previous=$(docker inspect -f '{{.Image}}' "$name")
    docker rm -f "$name"
fi

if run_app "$image" && health; then
    echo "DEPLOY SUCCESS"
    exit 0
fi

echo "DEPLOY FAILED"
docker rm -f "$name" || true

if [ -n "$previous" ]; then
    echo "START ROLLBACK"
    if run_app "$previous" && health; then
        echo "ROLLBACK SUCCESS"
    else
        echo "ROLLBACK FAILED"
    fi
fi

exit 1
