@echo off
REM Minimal mvnw.cmd — expects .mvn\wrapper\maven-wrapper.jar to exist
SETLOCAL
 set PRG=%~dp0
 java -cp "%PRG%\.mvn\wrapper\maven-wrapper.jar" org.apache.maven.wrapper.MavenWrapperMain %*
ENDLOCAL
