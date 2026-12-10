@echo off
setlocal

 Folder to store entries
set FOLDER=%USERPROFILE%JournalEntries
if not exist %FOLDER% mkdir %FOLDER%

MENU
cls
echo === Nothing to See Here Journal ===
echo.
echo 1. Write new entry
echo 2. View entries
echo 3. Exit
echo.
set p choice=Choose an option 

if %choice%==1 goto WRITE
if %choice%==2 goto VIEW
if %choice%==3 exit

goto MENU

WRITE
 Generate a temp file for the entry
set FILENAME=%FOLDER%%DATE~10,4%-%DATE~4,2%-%DATE~7,2%_%TIME~0,2%-%TIME~3,2%-%TIME~6,2%.txt

 Create a small VBScript to open Notepad with a custom title
(
echo Set WshShell = WScript.CreateObject(WScript.Shell)
echo WshShell.Run notepad.exe %FILENAME%, 1, True
echo WScript.Sleep 100
echo WshShell.AppActivate Notepad
echo WshShell.SendKeys ^{F4} 'close any dummy dialog if needed
)  %TEMP%OpenNotepadWithTitle.vbs

 Run the VBScript to open Notepad
cscript nologo %TEMP%OpenNotepadWithTitle.vbs

 Use PowerShell to set the Notepad window title
powershell -command $hwnd = (Get-Process notepad  Select-Object -First 1).MainWindowHandle; Add-Type '[DllImport(user32.dll)]^public static extern bool SetWindowText(IntPtr hWnd, string text);' -Name win32 -Namespace user32; [user32.win32]SetWindowText($hwnd, '===NTSHJ===')

del %TEMP%OpenNotepadWithTitle.vbs

goto MENU

VIEW
explorer %FOLDER%
goto MENU