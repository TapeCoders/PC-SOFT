@echo off
:: ===================================
::   JOURNAL_FULL_ULTIMATE_PRO_RESET_NOTEPAD
::   Ultimate Spy Journal with Notepad Option
:: ===================================
title System Tool
color 0F
setlocal EnableDelayedExpansion

:: ---------- CONFIG ----------
set "PASSWORD=SuperSecret007"
set "RESET_KEY=RESET_NOW_12345678"
set "FOLDER=%USERPROFILE%\AppData\Local\NTSHJ_Entries"
set "BACKUPFOLDER=%USERPROFILE%\AppData\Local\NTSHJ_Backups"

if not exist "%FOLDER%" mkdir "%FOLDER%"
if not exist "%BACKUPFOLDER%" mkdir "%BACKUPFOLDER%"

:: ---------- LOGIN ----------
:LOGIN
cls
echo Enter password to access system:
set /p userpass=Password: 

if "%userpass%"=="%PASSWORD%" goto THEME
if "%userpass%"=="%RESET_KEY%" goto RESET_PASSWORD

echo Incorrect password!
timeout /t 2 /nobreak >nul
exit

:: ---------- RESET PASSWORD ----------
:RESET_PASSWORD
cls
echo === Password Reset Mode ===
set /p newpass=Enter new password: 
if "%newpass%"=="" (
    echo Password cannot be empty.
    timeout /t 2 >nul
    goto LOGIN
)
set "PASSWORD=%newpass%"
echo Password has been reset successfully!
timeout /t 2 >nul
goto LOGIN

:: ---------- THEME ----------
:THEME
cls
echo Choose console theme:
echo 1. Green
echo 2. Blue
echo 3. Red
set /p theme=Choice:
if "%theme%"=="1" color 0A
if "%theme%"=="2" color 1F
if "%theme%"=="3" color 4F

:: ---------- MAIN MENU ----------
:MENU
cls
set "count=0"
for %%f in ("%FOLDER%\*.txt") do set /a count+=1

echo ==========================================
echo           === NTSHJ Spy Journal ===
echo ==========================================
echo Entries stored: %count%
echo.
echo 1. Write New Entry (Notepad)
echo 2. View Entries
echo 3. Search Entries
echo 4. Delete Entry
echo 5. Rename Entry
echo 6. Hide Window (Stealth Mode)
echo 7. Exit
echo.
set /p choice=Select [1-7]:

if "%choice%"=="1" goto WRITE
if "%choice%"=="2" goto VIEW
if "%choice%"=="3" goto SEARCH
if "%choice%"=="4" goto DELETE
if "%choice%"=="5" goto RENAME
if "%choice%"=="6" goto HIDE
if "%choice%"=="7" exit
goto MENU

:: ---------- WRITE ENTRY (Fixed Notepad) ----------
:WRITE
cls
echo === New Entry ===
echo (Notepad will open. Save and close Notepad when done.)
echo.

:: Timestamp for filename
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

:: Open Notepad
start "" notepad "%FILENAME%"

:: Wait for Notepad to close before continuing
:WAITNOTE
timeout /t 1 >nul
tasklist /FI "IMAGENAME eq notepad.exe" | find /I "notepad.exe" >nul
if %ERRORLEVEL%==0 goto WAITNOTE

:: Backup with Base64 encryption
powershell -Command ^
"$Text=[IO.File]::ReadAllText('%FILENAME%'); ^
$Enc=[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($Text)); ^
Set-Content -Path '%BACKUPFOLDER%\%%~nxFILENAME%%' -Value $Enc"

echo Entry saved and backup encrypted!
timeout /t 2 >nul
goto MENU

:: ---------- VIEW ----------
:VIEW
cls
set "index=0"
for %%f in ("%FOLDER%\*.txt") do (
    set /a index+=1
    echo !index!. %%~nxf
)
if %index%==0 (
    echo No entries found.
    pause
    goto MENU
)
echo.
set /p num=Enter number to view (or Enter to cancel):
if "%num%"=="" goto MENU
set "i=0"
for %%f in ("%FOLDER%\*.txt") do (
    set /a i+=1
    if !i! equ %num% (
        cls
        echo Viewing: %%~nxf
        echo --------------------------------------------
        type "%%f"
        echo --------------------------------------------
        pause
    )
)
goto MENU

:: ---------- SEARCH ----------
:SEARCH
cls
echo === Search Entries ===
set /p word=Keyword:
echo.
set "found=0"
for %%f in ("%FOLDER%\*.txt") do (
    findstr /i "%word%" "%%f" >nul
    if !errorlevel! equ 0 (
        set /a found+=1
        echo Found in: %%~nxf
    )
)
if %found%==0 echo No matches found.
echo.
pause
goto MENU

:: ---------- DELETE ----------
:DELETE
cls
set "index=0"
for %%f in ("%FOLDER%\*.txt") do (
    set /a index+=1
    echo !index!. %%~nxf
)
if %index%==0 (
    echo No entries to delete.
    pause
    goto MENU
)
set /p num=Enter number to delete:
if "%num%"=="" goto MENU
set "i=0"
for %%f in ("%FOLDER%\*.txt") do (
    set /a i+=1
    if !i! equ %num% (
        set /p confirm=Are you sure? (Y/N):
        if /i "!confirm!"=="Y" del "%%f" & echo Deleted.
    )
)
pause
goto MENU

:: ---------- RENAME ----------
:RENAME
cls
set "index=0"
for %%f in ("%FOLDER%\*.txt") do (
    set /a index+=1
    echo !index!. %%~nxf
)
if %index%==0 (
    echo No entries to rename.
    pause
    goto MENU
)
set /p num=Enter number to rename:
if "%num%"=="" goto MENU
set "i=0"
for %%f in ("%FOLDER%\*.txt") do (
    set /a i+=1
    if !i! equ %num% (
        echo Current name: %%~nxf
        set /p newname=New name (no .txt):
        ren "%%f" "!newname!.txt"
        echo Renamed.
    )
)
pause
goto MENU

:: ---------- HIDE WINDOW (STEALTH) ----------
:HIDE
start "" notepad
powershell -command "(New-Object -ComObject Shell.Application).MinimizeAll()"
goto MENU