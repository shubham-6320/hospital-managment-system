#!/bin/bash
echo "=== MedCore Hospital Management System ==="
echo "Compiling..."

mkdir -p out
find src -name "*.java" > sources.txt
javac -d out @sources.txt

if [ $? -ne 0 ]; then
    echo "[ERROR] Compilation failed. Make sure JDK 11+ is installed."
    exit 1
fi

echo "[OK] Compiled successfully."
echo "Launching application..."
java -cp out hospital.Main
