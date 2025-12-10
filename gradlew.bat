@if "%DEBUG%" == "" @echo off
@rem Gradle startup script for Windows: execute the build with gradle wrapper

setlocal

set DIRNAME=%~dp0
if "%DIRNAME%" == "" set DIRNAME=.
set APP_HOME=%DIRNAME%

@rem Find java.exe
if defined JAVA_HOME goto findJavaFromJavaHome
set JAVA_EXE=java.exe
%JAVA_EXE% -version >nul 2>&1
if "%ERRORLEVEL%" == "0" goto init
echo.
echo ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH.
echo.
goto fail

:findJavaFromJavaHome
set JAVA_HOME=%JAVA_HOME:"=%
set JAVA_EXE=%JAVA_HOME%/bin/java.exe

if exist "%JAVA_EXE%" goto init
echo.
echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
echo.
goto fail

:init
@rem Get command-line arguments, handling Windows variants

setlocal enabledelayedexpansion
for /F "usebackq tokens=*" %%a in (`ECHO ERRORLEVEL`) do set "ECHO_ERROR_CODE=%%a"

setlocal enableextensions enabledelayedexpansion
for /F "tokens=*" %%a in ('findstr /b /l "^" "%DIRNAME%\.gradle\gradle.properties" ^
 2^>nul') do (
  for /F "delims=" %%b in ("%%a") do (
    set "temp=%%b"
    setlocal disabledelayedexpansion
    setlocal enabledelayedexpansion
  )
)

"%JAVA_EXE%" -classpath "%DIRNAME%gradle\wrapper\gradle-wrapper.jar" org.gradle.wrapper.GradleWrapperMain %*

:end
endlocal
endlocal

if "%ERRORLEVEL%"=="0" goto mainEnd

:fail
rem Set variable GRADLE_EXIT_CONSOLE if you need the _script_ return code instead of
rem the _cmd.exe_ /c_ return code!
if  not "" == "%GRADLE_EXIT_CONSOLE%" exit 1
exit /b 1

:mainEnd
if "%OS%"=="Windows_NT" endlocal

:omega
