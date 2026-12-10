:WRITE
cls
echo === New Entry ===
echo (Type your entry in Notepad. Save and close Notepad when done.)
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

:: Open Notepad with the file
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