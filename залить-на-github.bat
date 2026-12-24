@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo   ZALIVKA IZMENENIY NA GITHUB   (v2)
echo ============================================
echo.
where git >nul 2>nul
if errorlevel 1 goto nogit
if exist .git goto havegit
echo Repozitoriy eshe ne podklyuchen k etoy papke.
set /p REPO=Vstav ssilku na repozitoriy i nazhmi Enter: 
if "%REPO%"=="" goto norepo
git init
git branch -M main
git remote add origin %REPO%
:havegit
set MSG=Obnovlenie Gold Box
set /p INP=Komentariy k obnovleniyu (Enter = standart): 
if not "%INP%"=="" set MSG=%INP%
echo.
git add -A
git commit -m "%MSG%"
echo.
echo === 1/3. Zabirayu obnovleniya s GitHub ===
git config pull.rebase false
git pull origin main --allow-unrelated-histories -X ours
if errorlevel 1 (
  echo Pervaya popytka ne proshla, probuyu eshe raz...
  git pull origin main --allow-unrelated-histories -X ours
)
echo.
echo === 2/3. Otpravlyayu izmeneniya na GitHub ===
git push -u origin main
if errorlevel 1 goto pushfail
echo.
echo === 3/3. Gotovo! ===
echo Cherez 3-7 minut v razdele Actions poyavitsya zelenaya galochka.
echo Potom skachay novyy APK iz Artifacts i ustanovi ego na telefon.
pause
exit /b 0
:pushfail
echo Push ne proshel. Probuyy zanovo: pull + push...
git pull origin main --allow-unrelated-histories -X ours
git push -u origin main
if errorlevel 1 echo Ne udalos otpravit. Prover internet i zapusti bat eshche raz.
pause
exit /b 0
:nogit
echo Git ne ustanovlen. Skachay: https://git-scm.com/download/win
pause
exit /b 1
:norepo
echo Nuzhna ssilka na repozitoriy.
pause
exit /b 1
