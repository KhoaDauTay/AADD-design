@echo off
rem Chep ban goc .agents sang .claude de Claude doc duoc. Bam dup la chay.
cd /d "%~dp0"
if not exist ".agents\rules" goto loi
if not exist ".agents\skills" goto loi
robocopy ".agents\rules" ".claude\rules" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 goto loi
robocopy ".agents\skills" ".claude\skills" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 goto loi
echo Xong. Claude da co luat va skill moi nhat.
echo Mo cuoc tro chuyen moi trong Claude de dung.
pause
exit /b 0
:loi
echo Chua chep duoc. Giu nguyen file nay trong thu muc AADD-Design roi thu lai.
pause
exit /b 1
