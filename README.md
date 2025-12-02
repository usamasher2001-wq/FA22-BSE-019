# Simple Java + Python Multi-Branch Project

This repository contains two small demo projects:

- A plain Java project (no Maven/Gradle)
- A Python project using pytest

Both projects include Jenkins Multibranch Pipeline support through separate Jenkinsfiles.

---

## Directory Layout

repo-root/
├─ README.md
├─ submission.md
├─ .gitignore
├─ jenkinsfiles/
│  ├─ java/Jenkinsfile
│  └─ python/Jenkinsfile
├─ java-project/
│  ├─ src/com/example/App.java
│  ├─ src/com/example/AppTest.java
│  ├─ scripts/compile.sh
│  ├─ scripts/run_tests.sh
│  ├─ scripts/create_jar.sh
│  └─ build/
├─ python-project/
│  ├─ requirements.txt
│  ├─ setup.py
│  ├─ src/app.py
│  └─ tests/test_app.py

---

## Java Project (No Maven)
Includes:
- compile.sh — compiles Java using javac
- run_tests.sh — runs a minimal Java test and produces a JUnit XML
- create_jar.sh — packages output into a runnable JAR

Local run: