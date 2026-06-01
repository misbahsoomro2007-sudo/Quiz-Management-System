#!/bin/bash
echo "============================================"
echo " QuizApp - Build and Run"
echo "============================================"

# Find JAR in lib/
JAR=$(ls lib/mysql-connector-*.jar 2>/dev/null | head -1)

if [ -z "$JAR" ]; then
    echo ""
    echo "ERROR: MySQL Connector JAR not found in lib/ folder!"
    echo "Download from: https://dev.mysql.com/downloads/connector/j/"
    echo "Place the .jar file inside the lib/ folder."
    echo ""
    exit 1
fi

echo "Using JAR: $JAR"
echo ""

mkdir -p out

echo "Compiling Java files..."
javac -cp "$JAR" -d out src/*.java

if [ $? -ne 0 ]; then
    echo ""
    echo "Compilation FAILED. Check errors above."
    exit 1
fi

echo "Compilation successful!"
echo ""
echo "Starting QuizApp GUI..."
java -cp "out:$JAR" Main
