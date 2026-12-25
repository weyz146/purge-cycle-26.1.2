@echo off
title PURGE CYCLE SMP Server (Fabric 26.1.2 / Loader 0.20.1)
cd /d "%~dp0"
if not exist "fabric-server-launch.jar" (
  echo Fabric server is not installed yet!
  echo Run install_fabric_server.bat first.
  pause
  exit /b 1
)
java @user_jvm_args.txt -jar fabric-server-launch.jar nogui %*
pause
