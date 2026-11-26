@echo off
setlocal

if "%~1"=="" (
  set /p msg=Commit message:
) else (
  set "msg=%~1"
)

if "%msg%"=="" (
  echo Commit message is required.
  exit /b 1
)

echo Running checks...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\check-all.ps1"
if errorlevel 1 (
  echo Checks failed. Nothing was committed.
  exit /b 1
)

git add -A
git commit -m "%msg%"
if errorlevel 1 (
  echo Nothing to commit.
  exit /b 1
)

git push
if errorlevel 1 exit /b 1

echo Done.
pause
