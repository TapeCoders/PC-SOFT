@echo off
title Nothing to See Here Journal
color 0A
setlocal EnableDelayedExpansion

:: Folder to store entries
set "FOLDER=%USERPROFILE%\JournalEntries"
if not exist "%FOLDER%" mkdir "%FOLDER%"

:MENU
cls
echo ==============================
echo      Nothing to See Here
echo ==============================
echo.
echo 1. Write New Entry
echo 2. View Entries
echo 3. Exit
echo.
set /p choice=Select an option [1-3]: 

if "%choice%"=="1" goto WRITE
if "%choice%"=="2" goto VIEW
if "%choice%"=="3" exit
echo.
echo Invalid selection. Please choose 1, 2, or 3.
timeout /t 2 /nobreak >nul
goto MENU

:WRITE
:: Generate a filename for the entry (handle leading zeroes)
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (
    set "MM=%%a"
    set "DD=%%b"
    set "YYYY=%%c"
)
for /f "tokens=1-3 delims=:., " %%a in ('echo %time%') do (
    set "HH=%%a"
    set "Min=%%b"
    set "Sec=%%c"
)
set "HH=!HH: =0!"
set "FILENAME=%FOLDER%\!YYYY!-!MM!-!DD!_!HH!-!Min!-!Sec!.txt"

:: Open Notepad with the entry file
start "" notepad "%FILENAME%"

:: Give Notepad a moment to open, then set title
timeout /t 1 /nobreak >nul
powershell -command ^
"$hwnd = (Get-Process notepad | Sort-Object StartTime -Descending | Select-Object -First 1).MainWindowHandle; ^
Add-Type '[DllImport(""user32.dll"")]^public static extern bool SetWindowText(IntPtr hWnd, string text);' -Name win32 -Namespace user32; ^
[user32.win32]::SetWindowText($hwnd, '===NTSHJ===')"

goto MENU

:VIEW
cls
echo Opening your journal entries folder...
explorer "%FOLDER%"
timeout /t 2 /nobreak >nul
goto MENU