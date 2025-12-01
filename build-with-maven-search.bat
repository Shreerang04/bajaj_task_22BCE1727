@echo off
echo ========================================
echo Building Bajaj Webhook Qualifier
echo ========================================
echo.

REM First, try to find Maven in PATH
where mvn >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Maven found in PATH!
    echo.
    goto :build
)

REM Check common Maven installation locations
echo Maven not in PATH. Checking common locations...
echo.

set "MVN_CMD="

if exist "C:\Program Files\Apache\maven\bin\mvn.cmd" (
    set "MVN_CMD=C:\Program Files\Apache\maven\bin\mvn.cmd"
    echo Found Maven at: C:\Program Files\Apache\maven\
    goto :build
)

if exist "C:\Program Files\apache-maven-3.9.6\bin\mvn.cmd" (
    set "MVN_CMD=C:\Program Files\apache-maven-3.9.6\bin\mvn.cmd"
    echo Found Maven at: C:\Program Files\apache-maven-3.9.6\
    goto :build
)

if exist "C:\Program Files\apache-maven-3.9.5\bin\mvn.cmd" (
    set "MVN_CMD=C:\Program Files\apache-maven-3.9.5\bin\mvn.cmd"
    echo Found Maven at: C:\Program Files\apache-maven-3.9.5\
    goto :build
)

if exist "C:\apache-maven\bin\mvn.cmd" (
    set "MVN_CMD=C:\apache-maven\bin\mvn.cmd"
    echo Found Maven at: C:\apache-maven\
    goto :build
)

if exist "%USERPROFILE%\apache-maven\bin\mvn.cmd" (
    set "MVN_CMD=%USERPROFILE%\apache-maven\bin\mvn.cmd"
    echo Found Maven at: %USERPROFILE%\apache-maven\
    goto :build
)

REM Maven not found anywhere
echo ERROR: Could not find Maven installation!
echo.
echo Please do ONE of these:
echo.
echo Option 1: Add Maven to PATH
echo   1. Find where you installed Maven (e.g., C:\Program Files\apache-maven-3.9.6)
echo   2. Press Windows + R, type: sysdm.cpl, press Enter
echo   3. Advanced tab -^> Environment Variables
echo   4. Under System variables, click New:
echo      Variable name: MAVEN_HOME
echo      Variable value: [your Maven installation path]
echo   5. Edit Path variable, add: %%MAVEN_HOME%%\bin
echo   6. Click OK on all dialogs
echo   7. CLOSE THIS WINDOW and open a NEW Command Prompt
echo   8. Run: mvn -version
echo.
echo Option 2: Tell me where Maven is installed
echo   - Open this file (build-with-maven-search.bat) in Notepad
echo   - Add your Maven path in the checks section
echo.
echo ========================================
pause
exit /b 1

:build
if "%MVN_CMD%"=="" (
    set "MVN_CMD=mvn"
)

echo Building with: %MVN_CMD%
echo.

call "%MVN_CMD%" clean package

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo ERROR: Build failed!
    echo Check the error messages above.
    echo ========================================
    pause
    exit /b 1
)

echo.
echo ========================================
echo Build Complete!
echo JAR file: target\bajaj-webhook-qualifier.jar
echo ========================================
echo.
echo Next steps:
echo 1. Update src\main\resources\application.properties
echo 2. Run: java -jar target\bajaj-webhook-qualifier.jar
echo ========================================
pause

