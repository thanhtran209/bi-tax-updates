@echo off
setlocal EnableDelayedExpansion
title Cai dat Bi Tax Tu Dong Cap Nhat Online (Chrome & Edge)
echo ================================================================
echo   BI TAX - CAI DAT TU DONG CAP NHAT ONLINE (CHROME ^& EDGE)
echo   Khong can quyen Admin - Khong can giai nen o cac ban sau
echo ================================================================
echo.

set "ROOT=%LOCALAPPDATA%\BiTax"
set "EXTDIR=%ROOT%\ext"
set "PS1=%ROOT%\bitax_updater.ps1"
set "LEGACY_VBS=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\BiTaxAutoUpdate.vbs"
if not exist "%ROOT%" mkdir "%ROOT%"

echo [1/4] Cai dat trinh dong bo bitax_updater.ps1...
if exist "%~dp0bitax_updater.ps1" (
  copy /Y "%~dp0bitax_updater.ps1" "%PS1%" >nul
) else (
  powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/thanhtran209/bi-tax-updates/main/bitax_updater.ps1' -OutFile $env:LOCALAPPDATA\BiTax\bitax_updater.ps1 -UseBasicParsing"
)
if not exist "%PS1%" (
  echo [LOI] Khong tai duoc bitax_updater.ps1. Kiem tra ket noi mang.
  pause
  exit /b 1
)

echo [2/4] Dang tai phien ban Bi Tax moi nhat tu GitHub...
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" -Force
if errorlevel 1 (
  echo [LOI] Khong dong bo duoc Bi Tax. Xem log tai: %ROOT%\update.log
  pause
  exit /b 1
)

echo [3/4] Dang ky tu dong kiem tra cap nhat ngam (moi 4 gio + khi mo may)...
if exist "%LEGACY_VBS%" del /F /Q "%LEGACY_VBS%" >nul 2>&1
schtasks /Create /F /TN "BiTaxAutoUpdate" /SC HOURLY /MO 4 /TR "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File \"%PS1%\"" >nul 2>&1
if errorlevel 1 echo [CANH BAO] Khong tao duoc tac vu BiTaxAutoUpdate moi 4 gio.
schtasks /Create /F /TN "BiTaxAutoUpdateLogon" /SC ONLOGON /TR "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File \"%PS1%\"" >nul 2>&1
if errorlevel 1 echo [CANH BAO] Khong tao duoc tac vu BiTaxAutoUpdateLogon khi mo may.

(
  echo @echo off
  echo title Cap nhat Bi Tax ngay
  echo powershell -NoProfile -ExecutionPolicy Bypass -File "%%LOCALAPPDATA%%\BiTax\bitax_updater.ps1" -Force
  echo echo.
  echo echo Xong! Hay bam nut Tai lai (Reload^) trong Bi Tax hoac khoi dong lai Chrome/Edge.
  echo pause
) > "%ROOT%\cap_nhat_bitax_ngay.bat"

echo [4/4] Sao chep duong dan thu muc vao Clipboard...
<nul set /p="%EXTDIR%"| clip

echo.
echo ================================================================
echo   HOAN TAT! CHI CAN NAP 1 LAN DUY NHAT VAO CHROME / EDGE:
echo   Thu muc da tu dong copy vao Clipboard:
echo   %EXTDIR%
echo.
echo   1. Mo Chrome: chrome://extensions  (hoac Edge: edge://extensions)
echo   2. Bat "Developer mode" (Che do danh cho nha phat trien)
echo   3. Bam "Load unpacked" (Tai tien ich da giai nen)
echo   4. Bam Ctrl+V vao o dia chi thu muc -> Enter -> Select Folder
echo.
echo   TU CAC BAN SAU (2.0.1, 2.1.0...):
echo   May se TU DONG tai va cap nhat vao thu muc tren moi 4 gio.
echo   Khong bao gio phai tai ZIP hay giai nen lai nua!
echo ================================================================
echo.
pause
