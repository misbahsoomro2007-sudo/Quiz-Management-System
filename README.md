# QuizApp — Complete Setup Guide

## Project Structure

    QuizAppComplete/
    ├── src/
    │   ├── Main.java            ← Entry point
    │   ├── QuizAppGUI.java      ← Full Swing GUI
    │   ├── LoginSystem.java
    │   ├── DBConnection.java
    │   ├── Question.java
    │   ├── MCQQuestion.java
    │   ├── Quiz1.java
    │   ├── QuestionDAO.java
    │   ├── ResultDAO.java
    │   ├── UserDAO.java
    │   ├── UserInfo.java
    │   └── FileHandler.java
    ├── lib/
    │   └── (put mysql-connector-j-x.x.x.jar here)
    ├── schema.sql               ← Run this in MySQL first
    ├── run.bat                  ← Windows: double-click to build & run
    ├── run.sh                   ← Linux/Mac: bash run.sh
    └── README.md

---

## Step 1 — Prerequisites

- Java 11 or higher  →  https://www.oracle.com/java/technologies/downloads/
- MySQL 8.x          →  https://dev.mysql.com/downloads/mysql/
- MySQL Connector/J  →  https://dev.mysql.com/downloads/connector/j/

---

## Step 2 — Database Setup

Open MySQL Workbench (or terminal) and run:

    mysql -u root -p < schema.sql

This creates:
- Database  : quizdb
- Tables    : users, questions, results
- Login     : admin / admin123
- Questions : 15 sample questions

---

## Step 3 — Add MySQL JAR

Download MySQL Connector/J and place the .jar file in:

    QuizAppComplete/lib/

---

## Step 4 — Run the App

### Windows
Double-click  run.bat  OR open Command Prompt:

    cd QuizAppComplete
    run.bat

### Linux / Mac

    cd QuizAppComplete
    chmod +x run.sh
    bash run.sh

---

## Login Credentials

    Username : admin
    Password : admin123

---

## Bugs Fixed from Original Code

| File            | Bug                                          | Fix                                    |
|-----------------|----------------------------------------------|----------------------------------------|
| LoginSystem     | Password hardcoded as "Root" in constructor  | Removed broken fields; stateless method|
| LoginSystem     | null check after PreparedStatement → NPE     | Moved null check before try-with-resources |
| ResultDAO       | Same NPE pattern                             | Same fix                               |
| UserDAO         | Same NPE pattern                             | Same fix                               |
| QuestionDAO     | No null check on connection                  | Added guard at top of method           |
| QuestionDAO     | correctIndex 1-based vs 0-based mismatch     | Subtract 1 when reading from DB        |
| DBConnection    | JDBC driver not explicitly loaded            | Added Class.forName()                  |
| Main            | qu.ShowResult() wrong method casing          | Renamed to showResult()                |
