@echo off
echo === MedCore Hospital Management System ===
echo Compiling...

if not exist out mkdir out

dir /s /b src\*.java > sources.txt
javac -d out @sources.txt

if %errorlevel% neq 0 (
    echo [ERROR] Compilation failed. Make sure JDK 11+ is installed.
    pause
    exit /b 1
)

echo [OK] Compiled successfully.
echo Launching application...
java -cp out hospital.Main

pause
