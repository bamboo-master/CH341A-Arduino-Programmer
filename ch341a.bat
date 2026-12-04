@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set "rootPath=%USERPROFILE%\AppData\Local\Arduino15\packages"

:: Строки для добавления
set "line1=ch341prog.name=CH341A"
set "line2=ch341prog.communication=usb"
set "line3=ch341prog.protocol=ch341a"
set "line4=ch341prog.program.protocol=ch341a"
set "line5=ch341prog.program.tool=avrdude"
set "line6=ch341prog.program.tool.default=avrdude"
set "line7=ch341prog.program.extra_params=-Pusb"

echo Searching AVR cores in: %rootPath%
echo.

for /f "delims=" %%d in ('dir /ad /s /b "%rootPath%" ^| findstr /R /I "\\hardware\\avr\\[^\\]*$"') do (
    set "targetDir=%%d"
    set "targetFile=%%d\programmers.txt"
    
    echo Checking folder: !targetDir!
    
    if exist "!targetFile!" (
        echo   File found: programmers.txt
        
        findstr /C:"!line1!" "!targetFile!" >nul 2>&1
        if !errorlevel! equ 0 (
            echo   Status: CH341A lines already exist. Skipping.
        ) else (
            echo   Action: Adding CH341A block...
            (
                echo.
                echo !line1!
                echo !line2!
                echo !line3!
                echo !line4!
                echo !line5!
                echo !line6!
                echo !line7!
            ) >> "!targetFile!"
            echo   Success: CH341A block added.
        )
    ) else (
        echo   Warning: programmers.txt not found. Skipping this folder.
    )
    echo.
)

echo Done.
endlocal
