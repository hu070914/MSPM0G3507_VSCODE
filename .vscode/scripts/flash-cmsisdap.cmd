@echo off
setlocal
set "WORKSPACE=%~1"
set "OPENOCD=%~2"
set "OPENOCD_SCRIPTS=%~3"
set "BUILD=%WORKSPACE%\build"
set "ELF="

for /f "delims=" %%F in ('dir /b /a-d "%BUILD%\*.elf" 2^>nul') do (
    set "ELF=%BUILD%\%%F"
)
if not defined ELF (echo No elf in %BUILD% & exit /b 1)

echo Flashing with CMSIS-DAP: %ELF%
set "ELF_FWD=%ELF:\=/%"
"%OPENOCD%" -s "%OPENOCD_SCRIPTS%" -f "%WORKSPACE:\=/%/linker/CFG_cmsisdap.cfg" -c "program {%ELF_FWD%} verify reset exit"
