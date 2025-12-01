@echo off
echo ========================================
echo Bajaj Qualifier - Build and Run
echo ========================================
echo.

REM Stop any running Java processes first
echo Stopping any running Java processes...
taskkill /F /IM java.exe >nul 2>&1
timeout /t 1 /nobreak >nul

echo Building project...
echo.

REM Find Maven
set "MVN_CMD="
if exist "C:\Program Files\Apache\maven\bin\mvn.cmd" (
    set "MVN_CMD=C:\Program Files\Apache\maven\bin\mvn.cmd"
)

if "%MVN_CMD%"=="" (
    where mvn >nul 2>nul
    if %ERRORLEVEL% EQU 0 (
        set "MVN_CMD=mvn"
    )
)

if "%MVN_CMD%"=="" (
    echo ERROR: Maven not found!
    pause
    exit /b 1
)

REM Build
call "%MVN_CMD%" clean package -DskipTests -q

if %ERRORLEVEL% NEQ 0 (
    echo Build failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build Complete! Now running...
echo ========================================
echo.

REM Run the application
java -jar target\bajaj-webhook-qualifier.jar

echo.
echo ========================================
echo Application finished.
echo ========================================
pause

