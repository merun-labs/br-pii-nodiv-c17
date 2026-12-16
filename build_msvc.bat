@echo off
cl /nologo /O2 /std:c17 /W4 pii_scanner.c /Fe:pii_scanner.exe
if errorlevel 1 exit /b 1
pii_scanner.exe
