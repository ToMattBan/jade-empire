#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [[ $EUID -ne 0 ]]; then
  echo "Please run as root: sudo $0 $*"
  exit 1
fi

IMAGE="127.0.0.1:8085/tomatt/jade_empire:latest"

docker build -t "$IMAGE" .
docker push "$IMAGE"
