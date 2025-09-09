@echo off
setlocal enabledelayedexpansion

set PISTATUS=http://pi-cam.local:6000/trigger_status/

echo starting...
:loop
REM check trigger 1
echo check trigger 1
for /f "delims=" %%i in ('curl -s %PISTATUS%1') do set RESULT=%%i
echo !RESULT! | find "true" >nul
if !errorlevel! == 0 goto action1

REM check trigger 2
echo check trigger 2
for /f "delims=" %%i in ('curl -s %PISTATUS%2') do set RESULT=%%i
echo !RESULT! | find "true" >nul
if !errorlevel! == 0 goto action2

REM check trigger 3
echo check trigger 3
for /f "delims=" %%i in ('curl -s %PISTATUS%3') do set RESULT=%%i
echo !RESULT! | find "true" >nul
if !errorlevel! == 0 goto action3

REM check trigger 4
echo check trigger 4
for /f "delims=" %%i in ('curl -s %PISTATUS%4') do set RESULT=%%i
echo !RESULT! | find "true" >nul
if !errorlevel! == 0 goto action4

REM check trigger 5
echo check trigger 5
for /f "delims=" %%i in ('curl -s %PISTATUS%5') do set RESULT=%%i
echo !RESULT! | find "true" >nul
if !errorlevel! == 0 goto action5

REM check trigger 6
echo check trigger 6
for /f "delims=" %%i in ('curl -s %PISTATUS%6') do set RESULT=%%i
echo !RESULT! | find "true" >nul
if !errorlevel! == 0 goto action6

echo waiting...
timeout /t 15 >nul
goto loop

:restart
echo starting...
start /im wpcmon.exe
goto loop

:action1
rem 5 min
echo trigger 1
set /a sleep=6
set /a elapsed=0
set /a total_seconds=300
:loop1
if !elapsed! geq !total_seconds! goto restart
taskkill /im wpcmon.exe /f
timeout /t !sleep! >nul
set /a elapsed+=sleep
goto loop1

:action2
rem 15 min
echo trigger 2
set /a sleep=6
set /a elapsed=0
set /a total_seconds=900
:loop2
if !elapsed! geq !total_seconds! goto restart
taskkill /im wpcmon.exe /f
timeout /t !sleep! >nul
set /a elapsed+=sleep
goto loop2

:action3
rem 30 min
echo trigger 3
set /a sleep=6
set /a elapsed=0
set /a total_seconds=1800
:loop3
if !elapsed! geq !total_seconds! goto restart
taskkill /im wpcmon.exe /f
timeout /t !sleep! >nul
set /a elapsed+=sleep
goto loop3

:action4
rem 60 min
echo trigger 4
set /a sleep=6
set /a elapsed=0
set /a total_seconds=3600
:loop4
if !elapsed! geq !total_seconds! goto restart
taskkill /im wpcmon.exe /f
timeout /t !sleep! >nul
set /a elapsed+=sleep
goto loop4

:action5
rem 120 min
echo trigger 5
set /a sleep=6
set /a elapsed=0
set /a total_seconds=7200
:loop5
if !elapsed! geq !total_seconds! goto restart
taskkill /im wpcmon.exe /f
timeout /t !sleep! >nul
set /a elapsed+=sleep
goto loop5

:action6
rem 180 min
echo trigger 6
set /a sleep=6
set /a elapsed=0
set /a total_seconds=10800
:loop6
if !elapsed! geq !total_seconds! goto restart
taskkill /im wpcmon.exe /f
timeout /t !sleep! >nul
set /a elapsed+=sleep
goto loop6