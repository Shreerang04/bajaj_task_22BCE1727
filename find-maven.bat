@echo off
echo ========================================
echo Maven Installation Checker
echo ========================================
echo.

REM Check if Maven is in PATH
where mvn >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo [SUCCESS] Maven is in your PATH!
    echo.
    mvn -version
    echo.
    echo You can now use: build.bat
    echo ========================================
    pause
    exit /b 0
)

echo [INFO] Maven is NOT in your PATH yet.
echo.
echo Searching for Maven installation...
echo.

set FOUND=0

if exist "C:\Program Files\Apache\maven\bin\mvn.cmd" (
    echo [FOUND] C:\Program Files\Apache\maven\
    set FOUND=1
)

if exist "C:\Program Files\apache-maven-3.9.6\bin\mvn.cmd" (
    echo [FOUND] C:\Program Files\apache-maven-3.9.6\
    set FOUND=1
)

if exist "C:\Program Files\apache-maven-3.9.5\bin\mvn.cmd" (
    echo [FOUND] C:\Program Files\apache-maven-3.9.5\
    set FOUND=1
)

if exist "C:\Program Files\apache-maven-3.9.0\bin\mvn.cmd" (
    echo [FOUND] C:\Program Files\apache-maven-3.9.0\
    set FOUND=1
)

if exist "C:\apache-maven\bin\mvn.cmd" (
    echo [FOUND] C:\apache-maven\
    set FOUND=1
)

if exist "%USERPROFILE%\apache-maven\bin\mvn.cmd" (
    echo [FOUND] %USERPROFILE%\apache-maven\
    set FOUND=1
)

if exist "D:\apache-maven\bin\mvn.cmd" (
    echo [FOUND] D:\apache-maven\
    set FOUND=1
)

echo.

if %FOUND% EQU 0 (
    echo [NOT FOUND] Maven installation not detected in common locations.
    echo.
    echo Please check where you extracted Maven.
    echo Common locations:
    echo   - C:\Program Files\
    echo   - C:\apache-maven\
    echo   - %USERPROFILE%\
    echo.
    echo After finding it, you need to add it to PATH.
) else (
    echo ========================================
    echo Maven is installed but NOT in your PATH!
    echo.
    echo TO FIX THIS:
    echo 1. Copy the path shown above that says [FOUND]
    echo 2. Press Windows + R
    echo 3. Type: sysdm.cpl
    echo 4. Press Enter
    echo 5. Go to Advanced tab -^> Environment Variables
    echo 6. Under System variables, click New:
    echo    Variable name: MAVEN_HOME
    echo    Variable value: [paste the path from [FOUND] above]
    echo 7. Find Path variable, click Edit
    echo 8. Click New, add: %%MAVEN_HOME%%\bin
    echo 9. Click OK on all dialogs
    echo 10. CLOSE THIS WINDOW
    echo 11. Open a NEW Command Prompt
    echo 12. Type: mvn -version
    echo.
    echo OR EASIER: Just use build-with-maven-search.bat
    echo It will find Maven automatically!
)

echo ========================================
pause

