@echo off
echo ============================================
echo  QuizApp - Build and Run
echo ============================================

REM Check if lib folder has the JAR
if not exist "lib\mysql-connector-j-8.x.x.jar" (
    echo.
    echo ERROR: MySQL Connector JAR not found in lib folder!
    echo Please download it from:
    echo   https://dev.mysql.com/downloads/connector/j/
    echo And place it in the lib\ folder, then rename it to:
    echo   mysql-connector-j-8.x.x.jar
    echo.
    pause
    exit /b 1
)

REM Find the actual JAR name (user may have different version)
for %%f in (lib\mysql-connector-*.jar) do set JAR=%%f

echo Using JAR: %JAR%
echo.

REM Create output folder
if not exist out mkdir out

REM Compile
echo Compiling Java files...
javac -cp "%JAR%" -d out src\*.java

if %errorlevel% neq 0 (
    echo.
    echo Compilation FAILED. Check errors above.
    pause
    exit /b 1
)

echo Compilation successful!
echo.

REM Run
echo Starting QuizApp GUI...
java -cp "out;%JAR%" Main

pause
