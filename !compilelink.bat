@echo off

rem Define ESCchar to use in ANSI escape sequences
rem https://stackoverflow.com/questions/2048509/how-to-echo-with-different-colors-in-the-windows-command-line
for /F "delims=#" %%E in ('"prompt #$E# & for %%E in (1) do rem"') do set "ESCchar=%%E"

for /f "tokens=2 delims==" %%a in ('wmic OS Get localdatetime /value') do set "dt=%%a"
set "YY=%dt:~2,2%" & set "YYYY=%dt:~0,4%" & set "MM=%dt:~4,2%" & set "DD=%dt:~6,2%"
set "DATESTAMP=%YYYY%-%MM%-%DD%"
for /f %%i in ('git rev-list HEAD --count') do (set REVISION=%%i)
echo REV.%REVISION% %DATESTAMP%

echo 	.ASCII /REV.%REVISION% %DATESTAMP%/ > VERSIO.MAC

@if exist ROBIN1.LST del ROBIN1.LST
@if exist ROBIN1.OBJ del ROBIN1.OBJ
@if exist ROBIN.MAP del ROBIN.MAP
@if exist ROBIN.SAV del ROBIN.SAV

tools\macro11.exe ROBIN1.MAC -l ROBIN1.lst -o ROBIN1.obj -rt11 -se -fe -ysl 32
if errorlevel 1 goto :Failed
findstr /RC:"^[ABDEILMNOPQRTUZ\*] " ROBIN1.lst
if %errorlevel%==0 goto :Failed
echo ROBIN1 COMPILED SUCCESSFULLY
for /f "tokens=3" %%a in ('findstr /C:"PPU block size" ROBIN1.lst') do echo PPU block size: %%a. bytes
for /f "tokens=3" %%a in ('findstr /C:"PPU block free" ROBIN1.lst') do echo PPU block free: %%a. bytes

tools\pclink11.exe /VERBOSITY:1 ROBIN1.obj /MAP /EXECUTE:ROBIN.SAV
if errorlevel 1 (
  echo ======= LINK FAILED =======
  goto :Failed
)
for /f "delims=" %%a in ('findstr /B "Undefined globals" ROBIN.MAP') do set "undefg=%%a"
if not "%undefg%"=="" (
  echo ======= LINK FAILED: Undefined globals =======
  goto :Failed
)
echo ROBIN LINKED SUCCESSFULLY

dir /-c ROBIN.SAV|findstr /R /C:"ROBIN.SAV"

echo %ESCchar%[92mSUCCESS%ESCchar%[0m
exit

:Failed
@echo off
echo %ESCchar%[91mFAILED%ESCchar%[0m
exit /b

:FileSize
set fsize=%~z1
exit /b 0
