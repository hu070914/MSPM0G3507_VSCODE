@echo off
setlocal
set "WORKSPACE=%~1"
set "JLINK=%~2"
if not defined JLINK if defined JLINK_ROOT set "JLINK=%JLINK_ROOT%\JLink.exe"
if not defined JLINK set "JLINK=C:\Program Files\SEGGER\JLink_V958\JLink.exe"
if not exist "%JLINK%" (echo JLink.exe not found: %JLINK% & exit /b 1)

set "BUILD=%WORKSPACE%\build"
set "ELF="

for /f "delims=" %%F in ('dir /b /a-d "%BUILD%\*.elf" 2^>nul') do (
    set "ELF=%BUILD%\%%F"
)
if not defined ELF (echo No elf in %BUILD% & exit /b 1)

echo Flashing with J-Link: %ELF%
(
echo device MSPM0G3507
echo si SWD
echo speed 4000
echo connect
echo erase
echo loadfile "%ELF%"
echo r
echo g
echo q
) > "%BUILD%\flash_cmd.jlink"

"%JLINK%" -commandfile "%BUILD%\flash_cmd.jlink"