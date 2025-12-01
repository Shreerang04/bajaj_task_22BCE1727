@echo off
echo ========================================
echo Building Bajaj Webhook Qualifier
echo ========================================
echo.

REM Create directories
if not exist "target\classes" mkdir target\classes

echo Compiling Java files...

REM Compile Java files
javac -d target/classes ^
  -cp "." ^
  src/main/java/com/bajaj/webhook/BajajWebhookApplication.java ^
  src/main/java/com/bajaj/webhook/config/RestTemplateConfig.java ^
  src/main/java/com/bajaj/webhook/constants/SqlQueries.java ^
  src/main/java/com/bajaj/webhook/dto/*.java ^
  src/main/java/com/bajaj/webhook/service/WebhookService.java ^
  src/main/java/com/bajaj/webhook/runner/ApplicationStartupRunner.java

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ========================================
    echo ERROR: Compilation failed!
    echo This approach requires downloading Spring Boot JARs manually.
    echo Please see INSTALL_MAVEN.md for Maven installation instructions.
    echo ========================================
    pause
    exit /b 1
)

echo.
echo ========================================
echo Compilation successful but JAR creation requires Maven.
echo Please install Maven or use an IDE like IntelliJ IDEA or Eclipse.
echo See INSTALL_MAVEN.md for instructions.
echo ========================================
pause

