@echo off
cd /d "%~dp0"
where java >nul 2>nul
if errorlevel 1 (
  echo Install Java 17 or newer and make sure java is on PATH.
  pause
  exit /b 1
)
echo Local classroom demo: Demo123456 for all three demo accounts.
echo Open http://127.0.0.1:8000 after startup.
java -Dbayt.demo=true -Dbayt.data=instance/classroom-demo -cp "classes;lib/*" bayt.Main
pause
