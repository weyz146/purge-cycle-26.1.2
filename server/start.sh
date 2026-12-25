#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f "fabric-server-launch.jar" ]; then
  echo "Fabric сервер ещё не установлен. Сначала запустите: ./install_fabric_server.sh"
  exit 1
fi

exec java @user_jvm_args.txt -jar fabric-server-launch.jar nogui "$@"
