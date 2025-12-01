@echo off
echo ========================================
echo Running Bajaj Webhook Qualifier
echo ========================================
echo.
if not exist "target\bajaj-webhook-qualifier.jar" (
    echo JAR file not found! Please build the project first using build.bat
    echo.
    pause
    exit /b 1
)
java -jar target\bajaj-webhook-qualifier.jar
pause

