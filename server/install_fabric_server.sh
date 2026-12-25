#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

MC_VER="26.1.2"
LOADER_VER="0.20.1"
INSTALLER_VER="2.0.1"
JAR_NAME="fabric-server-launch.jar"
URL="https://meta.fabricmc.net/v2/versions/loader/${MC_VER}/${LOADER_VER}/${INSTALLER_VER}/server/jar"

echo "=== Проверка Java 25 ==="
java -version

echo "=== Скачивание Fabric Server Launcher (${MC_VER} / Loader ${LOADER_VER}) ==="
curl -fL "$URL" -o "$JAR_NAME"

if [ ! -f eula.txt ]; then
  echo "eula=true" > eula.txt
  echo "Создан eula.txt (подтверждение Minecraft EULA: https://aka.ms/MinecraftEULA)."
fi

echo ""
echo "Готово! Запустите сервер командой: ./start.sh"
