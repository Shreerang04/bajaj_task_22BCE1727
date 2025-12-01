@echo off
echo ========================================
echo Building Bajaj Webhook Qualifier
echo ========================================
echo.

REM Check if Maven is installed
where mvn >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Maven is not installed or not in PATH!
    echo.
    echo Please choose one of these options:
    echo.
    echo Option 1: Install Maven
    echo   - See INSTALL_MAVEN.md for detailed instructions
    echo   - Quick: Download from https://maven.apache.org/download.cgi
    echo.
    echo Option 2: Use IntelliJ IDEA Community Edition (RECOMMENDED - FREE)
    echo   - Download from https://www.jetbrains.com/idea/download/
    echo   - Open this folder as a project
    echo   - Maven is built-in, no separate installation needed
    echo   - See INSTALL_MAVEN.md for step-by-step guide
    echo.
    echo Option 3: Use Eclipse IDE (FREE)
    echo   - Download from https://www.eclipse.org/downloads/
    echo   - Import as Maven project
    echo   - See INSTALL_MAVEN.md for instructions
    echo.
    echo ========================================
    pause
    exit /b 1
)

echo Maven found! Building project...
echo.
call mvn clean package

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
echo JAR file location: target\bajaj-webhook-qualifier.jar
echo ========================================
echo.
echo Next steps:
echo 1. Update src\main\resources\application.properties with your details
echo 2. Run: run.bat (or java -jar target\bajaj-webhook-qualifier.jar)
echo ========================================
pause

