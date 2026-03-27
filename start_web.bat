@echo off
setlocal
echo ==============================================
echo   BOOKSTORE MANAGEMENT SYSTEM - AUTO STARTUP
echo ==============================================

set "JAVA_HOME=C:\Program Files\Java\jdk-25"
set "PATH=%JAVA_HOME%\bin;%PATH%"

set "TOMCAT_DIR=C:\Users\Admin\Downloads\apache-tomcat-9.0.113-windows-x64\apache-tomcat-9.0.113"

set "PATH=%CD%\maven-3.9.6\bin;%PATH%"
echo [1/4] Use existing Maven in workspace...

echo.
echo [2/4] Building web application with Maven...
call mvn clean package -DskipTests
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Maven build failed! Check the code or POM.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo [3/4] Deploying to Local Tomcat...
copy /Y "target\BookstoreManagementSystem-1.0-SNAPSHOT.war" "%TOMCAT_DIR%\webapps\BookstoreManagementSystem.war"

echo.
echo [4/4] Starting Tomcat Web Server...
cd /d "%TOMCAT_DIR%\bin"
call startup.bat

echo.
echo ==============================================
echo Server is starting up! 
echo Please open your browser and go to:
echo http://localhost:8080/BookstoreManagementSystem
echo ==============================================
pause
