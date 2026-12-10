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
:: Generate filename for the entry
set "FILENAME=%FOLDER%\%DATE:~10,4%-%DATE:~4,2%-%DATE:~7,2%_%TIME:~0,2%-%TIME:~3,2%-%TIME:~6,2%.txt"

:: Open Notepad in a new window with your entry file
start "" notepad "%FILENAME%"

:: Wait 1 second then set the window title using PowerShell
powershell -command ^
"$hwnd = (Get-Process notepad | Sort-Object StartTime -Descending | Select-Object -First 1).MainWindowHandle; ^
Add-Type '[DllImport(""user32.dll"")]^public static extern bool SetWindowText(IntPtr hWnd, string text);' -Name win32 -Namespace user32; ^
[user32.win32]::SetWindowText($hwnd, '===NTSHJ===')"

goto MENU

:VIEW
explorer "%FOLDER%"
goto MENU