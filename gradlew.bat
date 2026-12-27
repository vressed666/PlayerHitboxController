@echo off
set APP_HOME=%~dp0
set GRADLE_HOME=%USERPROFILE%\.gradle\wrapper\manual\gradle-8.14.3
if not exist "%GRADLE_HOME%\bin\gradle.bat" (
  echo Downloading Gradle 8.14.3...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$u='https://services.gradle.org/distributions/gradle-8.14.3-bin.zip'; $z="$env:USERPROFILE\.gradle\wrapper\manual\gradle.zip"; New-Item -ItemType Directory -Force (Split-Path $z) ^| Out-Null; Invoke-WebRequest $u -OutFile $z; Expand-Archive -Force $z (Split-Path $z)"
)
call "%GRADLE_HOME%\bin\gradle.bat" -p "%APP_HOME%" %*
