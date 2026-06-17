@echo off
:: Specify the target folder path
set "TARGET_DIR=C:\Users\will.wilson\Documents\PDFs"

:: Specify the age threshold in days
set "DAYS=90"

echo Deleting files older than %DAYS% days from: %TARGET_DIR%

:: Delete files older than 90 days (Using uppercase @PATH and @FILE)
forfiles /p "%TARGET_DIR%" /s /m *.* /d -%DAYS% /c "cmd /c del /f /q @path"

:: Delete empty subfolders older than 90 days (Using uppercase @ISDIR)
forfiles /p "%TARGET_DIR%" /s /d -%DAYS% /c "cmd /c if @isdir==TRUE rd /s /q @path" 2>nul

echo Cleanup complete.
pause