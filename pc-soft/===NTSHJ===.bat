@echo off
setlocal

:: Folder to store entries
set "FOLDER=%USERPROFILE%\JournalEntries"
if not exist "%FOLDER%" mkdir "%FOLDER%"

:MENU
cls
echo === Nothing to See Here Journal ===
echo.
echo 1. Write new entry
echo 2. View entries
echo 3. Exit
echo.
set /p choice=Choose an option: 

if "%choice%"=="1" goto WRITE
if "%choice%"=="2" goto VIEW
if "%choice%"=="3" exit

goto MENU

:WRITE
set "FILENAME=%FOLDER%\%DATE:~10,4%-%DATE:~4,2%-%DATE:~7,2%_%TIME:~0,2%-%TIME:~3,2%-%TIME:~6,2%.txt"
echo Writing new entry...
notepad "%FILENAME%"
goto MENU

:VIEW
explorer "%FOLDER%"
goto MENU