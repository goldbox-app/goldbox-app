@echo off
cd /d "%~dp0"
echo ============================================
echo   PODKLYUCHENIE PAPKI K GITHUB  (odin raz)
echo ============================================
where git >nul 2>nul
if errorlevel 1 goto nogit
if exist .git goto have
git init -b main
if errorlevel 1 goto fail
git remote add origin https://github.com/goldbox-app/goldbox-app.git
:have
git config user.name "goldbox-app"
git config user.email "goldbox-app@users.noreply.github.com"
echo Svyazyvayus s GitHub. Zhdite...
git fetch origin
if errorlevel 1 goto nofetch
git reset origin/main
git add -A
git commit -m "Obnovlenie faylov proekta"
if errorlevel 1 goto nothing
echo Otpavlyayu fayly na GitHub.
echo Esli otkroetsya brauzer - voydi v svoi akkaunt GitHub. Eto odin raz.
git push -u origin main
if errorlevel 1 goto pushfail
echo.
echo ============================================
echo   GOTOWO! Fayly teper na GitHub.
echo   SBorka APK nachalas vo vkladke Actions.
echo ============================================
pause
exit /b 0

:nogit
echo.
echo Git ne nayden na etom kompyutere.
echo Ustanovi ego otsyuda: https://git-scm.com/download/win
echo Kachay versiyu 64-bit, ustanovka vse vremya "Dalee".
echo Posle ustanovki zakroy eto okno i zapusti skript ZANOVO.
pause
exit /b 1

:nofetch
echo.
echo Ne udalos svyazatsya s GitHub. Prover internet i poprobuy snova.
pause
exit /b 1

:nothing
echo.
echo Izmeneniy net - vse fayly uzhe sovpadayut s GitHub.
pause
exit /b 0

:pushfail
echo.
echo Ne udalos otpravit. Prover internet i poprobuy snova.
pause
exit /b 1

:fail
echo Chto-to poshlo ne tak. Prishli skrin okna Albise.
pause
exit /b 1
