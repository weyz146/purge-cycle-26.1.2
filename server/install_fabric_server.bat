@echo off
chcp 65001 >nul
cd /d "%~dp0"
set MC_VER=26.1.2
set LOADER_VER=0.20.1
set INSTALLER_VER=2.0.1
set JAR_NAME=fabric-server-launch.jar
set URL=https://meta.fabricmc.net/v2/versions/loader/%MC_VER%/%LOADER_VER%/%INSTALLER_VER%/server/jar

echo === Проверка Java 25 ===
java -version
if errorlevel 1 (
  echo [ОШИБКА] Java 25 не найдена! Установите Eclipse Temurin 25 (Adoptium).
  pause
  exit /b 1
)

echo === Скачивание Fabric Server Launcher (%MC_VER% / Loader %LOADER_VER%) ===
curl -fL "%URL%" -o "%JAR_NAME%"
if errorlevel 1 (
  echo [ОШИБКА] Не удалось скачать Fabric Server Launcher.
  pause
  exit /b 1
)

if not exist eula.txt (
  echo eula=true> eula.txt
)

echo.
echo Готово! Запустите сервер файлом start.bat
pause
