@echo off
cd /d "%~dp0"
echo ============================================
echo   ZALIVKA IZMENENIY NA GITHUB
echo ============================================
where git >nul 2>nul
if errorlevel 1 goto nogit
if not exist .git goto nosetup
git add -A
git diff --cached --quiet
if errorlevel 1 goto have
echo.
echo Izmeneniy net - zalivat nechego. Sohrani fayly snachala.
pause
exit /b 0

:have
set "MSG="
set /p MSG=CHTO IZMENILOS? Napishi slovo ili prosti Enter: 
if "%MSG%"=="" set "MSG=Obnovlenie"
git commit -m "%MSG%"
git push
if errorlevel 1 goto pushfail
echo.
echo ============================================
echo   GOTOWO! Zalito na GitHub.
echo   SBorka APK nachalas vo vkladke Actions.
echo ============================================
pause
exit /b 0

:nogit
echo.
echo Git ne nayden. Ustanovi: https://git-scm.com/download/win
pause
exit /b 1

:nosetup
echo.
echo Snachala zapusti fayl "1 NASTROYKA (odin raz).bat"
pause
exit /b 1

:pushfail
echo.
echo Ne udalos otpravit. Prover internet i poprobuy snova.
pause
exit /b 1
