@echo off
setlocal EnableDelayedExpansion

cd /d "I:\n14prayer\images" || (
    echo Failed to access I:\n14prayer\images
    pause
    exit /b 1
)

set count=1

rem First pass: rename all files to temporary names to avoid clashes
for /f "delims=" %%F in ('dir /b /a-d /on') do (
    ren "%%F" "__tmp__!count!%%~xF"
    set /a count+=1
)

set count=1

rem Second pass: rename temp files to final numbered names
for /f "delims=" %%F in ('dir /b /a-d /on') do (
    ren "%%F" "!count!%%~xF"
    set /a count+=1
)

echo Done.
pause
